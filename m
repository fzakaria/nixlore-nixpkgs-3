From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Thu, 27 Feb 2020 21:13:33 +0000
Message-ID: <81207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Package update request https://github.com/NixOS/nixpkgs/issues/81178
> The actual version is outdated and almost no extension work on it. I'm not skilled enough to mage the derivation (even if I'm currently trying :p).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

For some reason, I got the following non-fatal error upon first run (or `rm -rf ~/.cache/ulauncher_cache ~/.config/ulauncher`), which didn't seem to break anything:
```
2020-02-27 13:07:53,504 | ERROR | ulauncher: except_hook() | Uncaught exception
Traceback (most recent call last):
  File "/nix/store/xky23w5sd8mbm9rpgjl1b8iqz70kjc77-ulauncher-5.6.1/lib/python3.6/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 298, in bind_show_app_hotkey
    self.notify_hotkey_change(accel_name)
  File "/nix/store/xky23w5sd8mbm9rpgjl1b8iqz70kjc77-ulauncher-5.6.1/lib/python3.6/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 307, in notify_hotkey_change
    show_notification("Ulauncher", "Hotkey is set to %s" % display_name)
  File "/nix/store/xky23w5sd8mbm9rpgjl1b8iqz70kjc77-ulauncher-5.6.1/lib/python3.6/site-packages/ulauncher/utils/desktop/notification.py", line 13, in show_notification
    Notify.Notification.new(summary, body, icon).show()
gi.repository.GLib.GError: g-dbus-error-quark: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Notifications was not provided by any .service files (2)
```
Also, when changing the theme, I get a permission error for a cache file. This is fixed by running with `sudo`, but, of course, running as root doesn't sound like a good idea.
```
2020-02-27 13:11:26,641 | ERROR | ulauncher: except_hook() | Uncaught exception
Traceback (most recent call last):
  File "/nix/store/xky23w5sd8mbm9rpgjl1b8iqz70kjc77-ulauncher-5.6.1/lib/python3.6/site-packages/ulauncher/ui/windows/PreferencesUlauncherDialog.py", line 307, in prefs_set_theme_name
    ulauncher_window.init_theme()
  File "/nix/store/xky23w5sd8mbm9rpgjl1b8iqz70kjc77-ulauncher-5.6.1/lib/python3.6/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 227, in init_theme
    self.init_styles(theme.compile_css())
  File "/nix/store/xky23w5sd8mbm9rpgjl1b8iqz70kjc77-ulauncher-5.6.1/lib/python3.6/site-packages/ulauncher/utils/Theme.py", line 120, in compile_css
    with open(generated_css, 'w') as new_css_file:
PermissionError: [Errno 13] Permission denied: '/home/ajanse/.cache/ulauncher_cache/themes/ubuntu/generated.css'
```
Other than the issues listed above, Ulauncher seems to work fine.

I don't know what to do about the test in the derivation and the `disabled` attribute.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81207
base-commit: 99a2467722da3c72ef1eb20fe9992f8dc5c27527
