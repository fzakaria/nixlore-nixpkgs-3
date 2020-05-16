From: "lukasstevens" <lukasstevens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kwallet not launched by lightdm/gdm/sddm
Date: Sat, 16 May 2020 13:20:38 +0000
Message-ID: <87945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87945
X-GitHub-Login: lukasstevens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Kwallet does not launch on startup when enabled via `security.pam.services.lightdm.enableKwallet = true;`

**To Reproduce**
I have the following setup on NixOS 20.03:
- `security.pam.services.lightdm.enableKwallet = true;`
- `kwallet-pam` and `kdeFrameworks.kwallet` in `environment.systemPackages`
- `home-manager` manages the xsession which means that it generates a `.xsession` file that starts the window manager (i3 in my case)
- putting `${pkgs.kwallet-pam}/libexec/pam_kwallet_init` into `.xsession` via `home-manager`
- checking that `/run/current-system/sw/etc/xdg/autostart/pam_kwallet_init.desktop` is present
- checking `coredumpctl` does not turn up any results for `kwallet` (also see #69632).
- I also tried gdm and sddm with the same results

**Expected behavior**
Kwallet should launch and also unlock automatically (with NixOS 19.09 kwallet did start but the wallet was not unlocked automatically as in #69632).

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.33, NixOS, 20.03.1445.95b9c99f6d0 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(lukas): `"home-manager-20.03, home-manager-19-09-19.09"`
 - channels(root): `"nixos-20.03.1445.95b9c99f6d0, nixos-old-19.09.2426.9237a09d8ed"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87945
