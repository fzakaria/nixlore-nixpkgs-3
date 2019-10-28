From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kpasswdserver broken on 19.09
Date: Mon, 28 Oct 2019 08:42:17 +0000
Message-ID: <72150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72150
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
As of 19.09, dolphin can't connect to smb network drives becasue kpasswdserver is unable to start up but chrashes kiod5.

**To Reproduce**
Steps to reproduce the behavior:
1. Open dolphin
2. Enter `smb://live.sysinternals.com/` in the address bar, or any other smb share in your network
3. Dolphin displays a timeout or access denied, check `journalctl -rb` for the actual error

**Expected behavior**
Dolphin shows the smb share's content, using stored passwords if available.

**Screenshots**
`journalctl -rb`:
```
systemd[1]: systemd-coredump@116-5863-0.service: Succeeded.
systemd-coredump[5869]: Process 5862 (kiod5) of user 1000 dumped core.
xsession[1674]: kf5.kio.core: Can't communicate with kiod_kpasswdserver (for checkAuthInfo)!
xsession[1674]: kf5.kio.core: Can't communicate with kiod_kpasswdserver (for checkAuthInfo)!
dbus-daemon[1689]: [session uid=1000 pid=1687] Activated service 'org.kde.kpasswdserver' failed: Process org.kde.kpasswdserver received signal 6
systemd[1]: Started Process Core Dump (PID 5863/UID 0).
systemd[1]: systemd-coredump@115-5857-0.service: Succeeded.
systemd-coredump[5858]: Process 5856 (kiod5) of user 1000 dumped core.
org.kde.kpasswdserver[1689]: Available platform plugins are: wayland-org.kde.kwin.qpa.
org.kde.kpasswdserver[1689]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application m>
org.kde.kpasswdserver[1689]: qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
xsession[1674]: kio_smb: libsmb-auth-callback URL: QUrl("smb://live.sysinternals.com/IPC$")
xsession[1674]: kio_smb: auth_smbc_get_dat: set user= anonymous , workgroup= WORKGROUP  server= live.sysinternals.com , share= IPC$
dbus-daemon[1689]: [session uid=1000 pid=1687] Activating service name='org.kde.kpasswdserver' requested by ':1.125' (uid=1000 pid=5461 comm="sm>
xsession[1674]: kio_smb: libsmb-auth-callback URL: QUrl("smb://live.sysinternals.com/IPC$")
xsession[1674]: kio_smb: auth_smbc_get_dat: set user= anonymous , workgroup= WORKGROUP  server= live.sysinternals.com , share= IPC$
xsession[1674]: kf5.kio.core: Can't communicate with kiod_kpasswdserver (for checkAuthInfo)!
xsession[1674]: kf5.kio.core: Can't communicate with kiod_kpasswdserver (for checkAuthInfo)!
dbus-daemon[1689]: [session uid=1000 pid=1687] Activated service 'org.kde.kpasswdserver' failed: Process org.kde.kpasswdserver received signal 6
systemd[1]: Started Process Core Dump (PID 5857/UID 0).
org.kde.kpasswdserver[1689]: Available platform plugins are: wayland-org.kde.kwin.qpa.
org.kde.kpasswdserver[1689]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application m>
org.kde.kpasswdserver[1689]: qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
xsession[1674]: kio_smb: libsmb-auth-callback URL: QUrl("smb://live.sysinternals.com/IPC$")
xsession[1674]: kio_smb: auth_smbc_get_dat: set user= florian , workgroup= WORKGROUP  server= live.sysinternals.com , share= IPC$
xsession[1674]: kio_smb: updateCache  "/"
xsession[1674]: kio_smb: QUrl("smb://live.sysinternals.com/")
dbus-daemon[1689]: [session uid=1000 pid=1687] Activating service name='org.kde.kpasswdserver' requested by ':1.125' (uid=1000 pid=5461 comm="sm>
xsession[1674]: kio_smb: libsmb-auth-callback URL: QUrl("smb://live.sysinternals.com/IPC$")
xsession[1674]: kio_smb: auth_smbc_get_dat: set user= florian , workgroup= WORKGROUP  server= live.sysinternals.com , share= IPC$
xsession[1674]: kio_smb: updateCache  "/"
xsession[1674]: kio_smb: QUrl("smb://live.sysinternals.com/")
xsession[1674]: kio_smb: errNum 110
xsession[1674]: kio_smb: open  "smb://live.sysinternals.com/"   2   -1
```

**Additional context**
I guess this is caused by https://github.com/NixOS/nixpkgs/issues/65399
but I don't know enough about where kpasswdserver actually lives and comes from to fix this myself.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.7, NixOS, 19.09.907.f6dac808387 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.907.f6dac808387, nixos-unstable-20.03pre198214.4cd2cb43fb3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:

```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgs.dolphin
# a list of nixos modules affected by the problem
module: services.xserver.desktopManager.plasma5
```
cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72150
