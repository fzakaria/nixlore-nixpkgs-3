From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon: unable to logout from session
Date: Tue, 30 Apr 2019 15:03:46 +0000
Message-ID: <60496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60496
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I reproducibly get this log message when trying to **log out** from wingpanel.

`Apr 30 17:00:14 ethmoid io.elementary.cerbere.desktop[6410]: GDBus.Error:org.freedesktop.login1.NoUserForPID: Caller does not belong to any logged in user or lingering user`

When i try to **lock** the screen:

`Apr 30 17:05:52 ethmoid io.elementary.cerbere.desktop[6410]: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.ScreenSaver was not provided by any .service files
`

When i try to **suspend**:

`Apr 30 17:06:18 ethmoid io.elementary.cerbere.desktop[6410]: GDBus.Error:org.freedesktop.DBus.Error.InteractiveAuthorizationRequired: Interactive authentication required.
`

When i try to **shut down**:

`Apr 30 17:06:52 ethmoid io.elementary.cerbere.desktop[6410]: GDBus.Error:org.freedesktop.DBus.Error.InteractiveAuthorizationRequired: Interactive authentication required.
`

When i try to **restart**:

`Apr 30 17:07:26 ethmoid io.elementary.cerbere.desktop[6410]: GDBus.Error:org.freedesktop.DBus.Error.InteractiveAuthorizationRequired: Interactive authentication required.
`

## Workaround

Create another user and switch to that user. The login screen appears and the system is practically locked. Just login with your user the next time you need the system.

@worldofpeace 

### Steps to reproduce

1. open `journalctl -f`
2. try to logout
3. see only the log message

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.03.172361.cf3e277dd0b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172361.cf3e277dd0b, nixos-hardware, nixos-unstable-19.09pre177249.dfd8f84aef1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60496
