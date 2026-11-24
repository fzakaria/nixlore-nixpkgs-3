From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] accountsservice: add support for immutable users + sandboxing
Date: Tue, 24 Nov 2026 16:11:33 +0000
Message-ID: <592634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592634
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124161133.sk9FsMzntpIW2xTqg4N-7oCp81OyyutdBJVoRbRYauY@z>

## Issue

I found a crash in accounts-daemon that only affects NixOS systems with `users.mutableUsers = false`. It is caused by a nixpkgs patch.

### Who is impacted?

NixOS systems with `users.mutableUsers = false` and `services.accounts-daemon.enable = true`. GNOME, COSMIC, Cinnamon, Pantheon and LightDM enable the daemon.

### Reproudction
```accountservice-crash.nix
{
  nixpkgs ? ./.,
}:
let
  pkgs = import nixpkgs { };
in
pkgs.testers.runNixOSTest {
  name = "as-crash";
  nodes.immutable = {
    services.accounts-daemon.enable = true;
    security.polkit.enable = true;
    users.mutableUsers = false;
    users.allowNoPasswordLogin = true;
    users.users.alice = {
      isNormalUser = true;
    };
  };
  testScript = ''
    immutable.start_job("accounts-daemon.service")
    immutable.wait_for_unit("accounts-daemon.service")
    pid = immutable.succeed("systemctl show -p MainPID --value accounts-daemon").strip()
    for method in ["SetRealName s Eve", "SetShell s /bin/sh", "SetPassword ss x y"]:
        print("### alice " + method + ": " + immutable.execute(f"su - alice -c 'busctl call -- org.freedesktop.Accounts /org/freedesktop/Accounts/User1000 org.freedesktop.Accounts.User {method}' 2>&1")[1])
        immutable.sleep(2)
        print("### MainPID " + immutable.execute("systemctl show -p MainPID -p NRestarts -p ActiveState accounts-daemon | tr '\\n' ' '")[1])
    print("### coredumps: " + immutable.execute("coredumpctl list --no-pager 2>&1 | tail -n +2 | wc -l")[1])
    print("### start pid " + pid)
  '';
}
```
```bash
$ nix-build accountsservice-crash.nix --arg nixpkgs 'fetchTarball "https://github.com/NixOS/nixpkgs/archive/9861f4a9fe3d.tar.gz"' --no-out-link
unpacking 'https://github.com/NixOS/nixpkgs/archive/9861f4a9fe3d.tar.gz' into the Git cache...
/nix/store/g59by66pggn0fr816vc53nj8mchsv7az-vm-test-run-as-crash

$ nix log $(nix-instantiate accountsservice-crash.nix --arg nixpkgs 'fetchTarball "https://github.com/NixOS/nixpkgs/archive/9861f4a9fe3d.tar.gz"') | grep -E '^### |segfault'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
immutable # [   19.813624] accounts-daemon[614]: segfault at 5fa943936f5f ip 000071c42913bdcd sp 00007ffc87b47a18 error 4 in libgobject-2.0.so.0.9000.1[41dcd,71c42910b000+3a000] likely on CPU 0 (core 0, socket 0)
### alice SetRealName s Eve: Call failed: Modifying users not supported without users.mutableUsers
### MainPID ActiveState=active MainPID=614 NRestarts=0 
### alice SetShell s /bin/sh: Call failed: Remote peer disconnected
### MainPID ActiveState=failed MainPID=0 NRestarts=0 
immutable # [   24.530658] accounts-daemon[823]: segfault at 5d4b6cc6b89d ip 00007444d4036dcd sp 00007ffd6b631dc8 error 4 in libgobject-2.0.so.0.9000.1[41dcd,7444d4006000+3a000] likely on CPU 0 (core 0, socket 0)
### alice SetPassword ss x y: Call failed: Modifying users not supported without users.mutableUsers
### MainPID ActiveState=failed MainPID=0 NRestarts=0 
### coredumps: 2
### start pid 614
```
## Commits

- **accountsservice: return TRUE from methods disabled for immutable users**
> The D-Bus method handlers return gboolean, but the guards in Disable-methods-that-change-files-in-etc.patch end with a bare return. GDBus then gets an undefined value after the error reply is sent.
>
> With `users.mutableUsers = false`, a call such as `SetRealName` on one's own account crashes accounts-daemon in `g_object_unref`. GCC 14 reports this as an error, and `-Wno-error=return-mismatch` hid it.
>
> Drop that flag, so the compiler catches this mistake again.

- **accountsservice: drop unneeded GCC 14 workarounds**
> accountsservice 26.27.3 builds with GCC 14 without `-Wno-error=deprecated-declarations` and `-Wno-error=implicit-function-declaration`.

- **accountsservice: reject account type, expiration and auto-login changes when users are immutable**
> SetAccountType runs usermod, SetPasswordExpirationPolicy and SetUserExpirationPolicy run chage, and SetAutomaticLogin writes the display manager config. With `users.mutableUsers = false`, activation overwrites these changes. SetPasswordExpirationPolicy also lets users change the password aging of their own account without admin rights ([accountsservice!190](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/merge_requests/190)).
>
> Return the same NotSupported error as the other disabled methods.

- **nixos/accountsservice: sandbox accounts-daemon when users are immutable**
> The upstream unit gives the daemon write access to `/etc` and the home folders, and every capability, for the shadow tools it runs. With `users.mutableUsers = false`, our patch rejects every method that runs these tools.
>
> Now we remove write access to `/etc` and the home folders, keep only `CAP_SETUID` and `CAP_SETGID` for reading icons as the caller, and add `NoNewPrivileges`, a system call filter and protection for the clock, hostname and kernel logs.
>
> The score in `systemd-analyze security` drops from 5.5 MEDIUM to 1.7 OK. Systems with mutable users are unchanged.

- **nixos/tests/accountsservice: test immutable users**
> Add a node with `users.mutableUsers = false`. Check that users are still listed for the greeter, that they can still set their icon, email and language, that every method that changes users is rejected, that `/etc/passwd`, `/etc/shadow` and `/etc/group` do not change, and that the daemon cannot write to `/etc` or home folders. Check that users can still be created, renamed and deleted on the node with mutable users.

Assisted-By: Claude Code Opus 5.5

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ for n in machine immutable; do U=$(nix-build -A nixosTests.accountsservice.nodes.$n.system.build.toplevel --no-out-link); echo -n "$n: "; systemd-analyze security --offline=true --root=$U $U/etc/systemd/system/accounts-daemon.service | tail -1; done
machine: → Overall exposure level for accounts-daemon.service: 5.5 MEDIUM 😐
immutable: → Overall exposure level for accounts-daemon.service: 1.7 OK 🙂
→ Overall exposure level for accounts-daemon.service: 1.7 OK 🙂
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ $(nix-build -A accountsservice --no-out-link)/libexec/accounts-daemon --version
accounts-daemon 26.27.3
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 592634 --no-shell --print-result

================================================================================
PR #592634: accountsservice: add support for immutable users + sandboxing
================================================================================
Author: 81reap
Branch: 81reap:accountsservice-pure-users -> NixOS:master
State: open

[...]

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/592634
--------- Report for 'x86_64-linux' ---------
2 packages blacklisted:
nixos-install-tools tests.nixos-functions.nixos-test

1 package failed to build:
kdePackages.plasma-mobile

131 packages built:
accountsservice budgie-control-center budgie-desktop budgie-desktop-with-plugins budgie-gsettings-overrides budgie-systemmonitor-applet budgie-user-indicator-redux cinnamon cinnamon-gsettings-overrides cinnamon-screensaver cosmic-store eloquent field-monitor flatpak flatpak-builder fractal gdm gnome-applets gnome-browser-connector gnome-builder gnome-control-center gnome-flashback gnome-initial-setup gnome-manuals gnome-panel gnome-panel-with-modules gnome-session gnome-shell autenticacao-gov-pt-bin gnome-software gnome.nixos-gsettings-overrides gnomeExtensions.easyScreenCast gnomeExtensions.gsconnect gtklock-userinfo-module kara kdePackages.bluedevil kdePackages.discover kdePackages.flatpak-kcm kdePackages.kdeplasma-addons kdePackages.kinfocenter kdePackages.koi kdePackages.plasma-bigscreen kdePackages.plasma-browser-integration kdePackages.plasma-desktop kdePackages.plasma-login-manager kdePackages.plasma-pa kdePackages.plasma-setup kdePackages.plasma-workspace kdePackages.powerdevil kdePackages.print-manager kdePackages.xdg-desktop-portal-kde libfoundry lightdm lightdm-gtk-greeter lightdm-mini-greeter lightdm-mobile-greeter lightdm-slick-greeter lightdm-tiny-greeter lightdm_qt lomiri.hfd-service ayatana-indicator-messages lomiri.lomiri lomiri.lomiri-session lomiri.lomiri-system-settings lomiri.lomiri-system-settings-unwrapped lomiri.lomiri-telephony-service malcontent malcontent-ui marble-shell-theme mate-control-center mate-settings-daemon-wrapped ayatana-indicator-sound ayatana-indicator-display pantheon.appcenter pantheon.elementary-default-settings budgie-analogue-clock-applet lomiri.lomiri-indicator-datetime pantheon.elementary-monitor pantheon.elementary-onboarding nordic pantheon.elementary-settings-daemon pantheon.sideload pantheon.switchboard-plug-about pantheon.switchboard-plug-applications pantheon.switchboard-plug-keyboard pantheon.switchboard-plug-pantheon-shell pantheon.switchboard-plug-parental-controls pantheon.switchboard-plug-power pantheon.switchboard-plug-security-privacy pantheon.wingpanel-applications-menu pantheon.wingpanel-indicator-power pantheon.wingpanel-quick-settings bazaar pantheon.xdg-desktop-portal-pantheon pantheon.wingpanel-with-indicators phosh-mobile-settings phrog plasma-panel-colorizer plasma-panel-spacer-extended adapta-gtk-theme gnome-tweaks regreet quiver-launcher-unwrapped superlight swaysettings phosh pantheon.elementary-gsettings-schemas streamcontroller tokyonight-gtk-theme vala-language-server vscode-extensions.prince781.vala warehouse pantheon.elementary-greeter waytrogen xdg-desktop-portal wemeet xdg-desktop-portal-gnome themechanger xdg-desktop-portal-gtk xdg-desktop-portal-cosmic xdg-desktop-portal-phosh xdg-desktop-portal-shana xdg-desktop-portal-termfilechooser xdg-desktop-portal-luminous xfce4-whiskermenu-plugin xdg-desktop-portal-xapp ayatana-indicator-datetime utterly-nord-plasma pantheon.elementary-session-settings pantheon.switchboard-with-plugs quiver-launcher

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-592634-1/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592634`
Commit: `cf8a8dd6d8614657c28a84b35c62bef9b7418545`

---
### `x86_64-linux`
<details>
  <summary>⏩ 2 packages blacklisted:</summary>
  <ul>
    <li>nixos-install-tools</li>
    <li>tests.nixos-functions.nixos-test</li>
  </ul>
</details>
<details>
  <summary>❌ 1 package failed to build:</summary>
  <ul>
    <li>kdePackages.plasma-mobile</li>
  </ul>
</details>
<details>
  <summary>✅ 131 packages built:</summary>
  <ul>
    <li>accountsservice</li>
    <li>budgie-control-center</li>
    <li>budgie-desktop</li>
    <li>budgie-desktop-with-plugins</li>
    <li>budgie-gsettings-overrides</li>
    <li>budgie-systemmonitor-applet</li>
    <li>budgie-user-indicator-redux</li>
    <li>cinnamon</li>
    <li>cinnamon-gsettings-overrides</li>
    <li>cinnamon-screensaver</li>
    <li>cosmic-store</li>
    <li>eloquent</li>
    <li>field-monitor</li>
    <li>flatpak</li>
    <li>flatpak-builder</li>
    <li>fractal</li>
    <li>gdm</li>
    <li>gnome-applets</li>
    <li>gnome-browser-connector</li>
    <li>gnome-builder</li>
    <li>gnome-control-center</li>
    <li>gnome-flashback</li>
    <li>gnome-initial-setup</li>
    <li>gnome-manuals</li>
    <li>gnome-panel</li>
    <li>gnome-panel-with-modules</li>
    <li>gnome-session</li>
    <li>gnome-shell</li>
    <li>autenticacao-gov-pt-bin</li>
    <li>gnome-software</li>
    <li>gnome.nixos-gsettings-overrides</li>
    <li>gnomeExtensions.easyScreenCast</li>
    <li>gnomeExtensions.gsconnect</li>
    <li>gtklock-userinfo-module</li>
    <li>kara</li>
    <li>kdePackages.bluedevil</li>
    <li>kdePackages.discover</li>
    <li>kdePackages.flatpak-kcm</li>
    <li>kdePackages.kdeplasma-addons</li>
    <li>kdePackages.kinfocenter</li>
    <li>kdePackages.koi</li>
    <li>kdePackages.plasma-bigscreen</li>
    <li>kdePackages.plasma-browser-integration</li>
    <li>kdePackages.plasma-desktop</li>
    <li>kdePackages.plasma-login-manager</li>
    <li>kdePackages.plasma-pa</li>
    <li>kdePackages.plasma-setup</li>
    <li>kdePackages.plasma-workspace</li>
    <li>kdePackages.powerdevil</li>
    <li>kdePackages.print-manager</li>
    <li>kdePackages.xdg-desktop-portal-kde</li>
    <li>libfoundry</li>
    <li>lightdm</li>
    <li>lightdm-gtk-greeter</li>
    <li>lightdm-mini-greeter</li>
    <li>lightdm-mobile-greeter</li>
    <li>lightdm-slick-greeter</li>
    <li>lightdm-tiny-greeter</li>
    <li>lightdm_qt</li>
    <li>lomiri.hfd-service</li>
    <li>ayatana-indicator-messages</li>
    <li>lomiri.lomiri</li>
    <li>lomiri.lomiri-session</li>
    <li>lomiri.lomiri-system-settings</li>
    <li>lomiri.lomiri-system-settings-unwrapped</li>
    <li>lomiri.lomiri-telephony-service</li>
    <li>malcontent</li>
    <li>malcontent-ui</li>
    <li>marble-shell-theme</li>
    <li>mate-control-center</li>
    <li>mate-settings-daemon-wrapped</li>
    <li>ayatana-indicator-sound</li>
    <li>ayatana-indicator-display</li>
    <li>pantheon.appcenter</li>
    <li>pantheon.elementary-default-settings</li>
    <li>budgie-analogue-clock-applet</li>
    <li>lomiri.lomiri-indicator-datetime</li>
    <li>pantheon.elementary-monitor</li>
    <li>pantheon.elementary-onboarding</li>
    <li>nordic</li>
    <li>pantheon.elementary-settings-daemon</li>
    <li>pantheon.sideload</li>
    <li>pantheon.switchboard-plug-about</li>
    <li>pantheon.switchboard-plug-applications</li>
    <li>pantheon.switchboard-plug-keyboard</li>
    <li>pantheon.switchboard-plug-pantheon-shell</li>
    <li>pantheon.switchboard-plug-parental-controls</li>
    <li>pantheon.switchboard-plug-power</li>
    <li>pantheon.switchboard-plug-security-privacy</li>
    <li>pantheon.wingpanel-applications-menu</li>
    <li>pantheon.wingpanel-indicator-power</li>
    <li>pantheon.wingpanel-quick-settings</li>
    <li>bazaar</li>
    <li>pantheon.xdg-desktop-portal-pantheon</li>
    <li>pantheon.wingpanel-with-indicators</li>
    <li>phosh-mobile-settings</li>
    <li>phrog</li>
    <li>plasma-panel-colorizer</li>
    <li>plasma-panel-spacer-extended</li>
    <li>adapta-gtk-theme</li>
    <li>gnome-tweaks</li>
    <li>regreet</li>
    <li>quiver-launcher-unwrapped</li>
    <li>superlight</li>
    <li>swaysettings</li>
    <li>phosh</li>
    <li>pantheon.elementary-gsettings-schemas</li>
    <li>streamcontroller</li>
    <li>tokyonight-gtk-theme</li>
    <li>vala-language-server</li>
    <li>vscode-extensions.prince781.vala</li>
    <li>warehouse</li>
    <li>pantheon.elementary-greeter</li>
    <li>waytrogen</li>
    <li>xdg-desktop-portal</li>
    <li>wemeet</li>
    <li>xdg-desktop-portal-gnome</li>
    <li>themechanger</li>
    <li>xdg-desktop-portal-gtk</li>
    <li>xdg-desktop-portal-cosmic</li>
    <li>xdg-desktop-portal-phosh</li>
    <li>xdg-desktop-portal-shana</li>
    <li>xdg-desktop-portal-termfilechooser</li>
    <li>xdg-desktop-portal-luminous</li>
    <li>xfce4-whiskermenu-plugin</li>
    <li>xdg-desktop-portal-xapp</li>
    <li>ayatana-indicator-datetime</li>
    <li>utterly-nord-plasma</li>
    <li>pantheon.elementary-session-settings</li>
    <li>pantheon.switchboard-with-plugs</li>
    <li>quiver-launcher</li>
  </ul>
</details>


---
<details>
<summary>kdePackages.plasma-mobile</summary>
<pre>      You can qualify the access with its id to avoid this warning.

Suggested change:
-                        + (KScreenOSDUtil.outputs &gt; 1 ? &quot;true&quot; : (component.initialConvergenceMode ? &quot;TRUE&quot; : &quot;FALSE&quot;)));
                                                                   ^^^^^^^^^^
Warning: /nix/store/n37c570jibcwf43s8w0n6py3hydhi6a2-plasma-mobile-6.8.4/lib/qt-6/qml/org/kde/plasma/private/mobileshell/KScreenOSDProvider.qml:28:61: Unqualified access [unqualified]
            ShellSettings.Settings.convergenceModeEnabled = KScreenOSDUtil.outputs &gt; 1 ? true : initialConvergenceMode;
                                                            ^^^^^^^^^^^^^^
Warning: /nix/store/n37c570jibcwf43s8w0n6py3hydhi6a2-plasma-mobile-6.8.4/lib/qt-6/qml/org/kde/plasma/private/mobileshell/KScreenOSDProvider.qml:28:97: Unqualified access [unqualified]
            ShellSettings.Settings.convergenceModeEnabled = KScreenOSDUtil.outputs &gt; 1 ? true : initialConvergenceMode;
                                                                                                ^^^^^^^^^^^^^^^^^^^^^^
Info: initialConvergenceMode is a member of a parent element.
      You can qualify the access with its id to avoid this warning.

Suggested change:
            ShellSettings.Settings.convergenceModeEnabled = KScreenOSDUtil.outputs &gt; 1 ? true : component.initialConvergenceMode;
                                                                                                ^^^^^^^^^^
Warning: /nix/store/n37c570jibcwf43s8w0n6py3hydhi6a2-plasma-mobile-6.8.4/lib/qt-6/qml/org/kde/plasma/private/mobileshell/KScreenOSDProvider.qml:33:13: Unqualified access [unqualified]
        if (KScreenOSDUtil.outputs &lt; 2) {
            ^^^^^^^^^^^^^^</pre>
</details>

$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-592634-1/nixpkgs
```
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
```bash
$ nix-build -A nixosTests.accountsservice --no-out-link
/nix/store/95h02vhx01l8c2fw4z5vp757dmcq3b95-vm-test-run-accountsservice
```
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592634
base-commit: 23f814119ad78e2259748d44dc985ee0adda6f79
