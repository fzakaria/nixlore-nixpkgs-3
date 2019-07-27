From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd user services are not stopped automatically
Date: Sat, 27 Jul 2019 09:44:54 +0000
Message-ID: <65462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65462
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After disabling a systemd user service, the service file got removed but the service is not stopped and keeps running.

If you have any pointers on how to fix this, I would love to create a PR!

**To Reproduce**
Steps to reproduce the behavior:
1. Add to `configuration.nix`:
```nix
{
  programs.nm-applet.enable = true;
}
```
2. Run `nixos-rebuild test`
3. User service runs perfectly fine
4. Remove the line added in 1.
5. Run `nixos-rebuild test`
6. Service is still running, but unit file is not found:
```
$> systemctl --user status nm-applet.service
● nm-applet.service
   Loaded: not-found (Reason: Unit nm-applet.service not found.)
   Active: active (running) since Sat 2019-07-27 11:24:01 CEST; 14min ago
 Main PID: 1085 (.nm-applet-wrap)
   CGroup: /user.slice/user-1000.slice/user@1000.service/nm-applet.service
           └─1085 /nix/store/r449f15ff5wa2lparj3hspdbvxn98nq7-network-manager-applet-1.8.20/bin/nm-applet

Jul 27 11:24:01 argon systemd[1024]: Started Network manager applet.
Jul 27 11:24:01 argon .nm-applet-wrap[1085]: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Jul 27 11:34:13 argon systemd[1024]: nm-applet.service: Current command vanished from the unit file, execution of the command list won't be resumed.
```

**Expected behavior**
After I disable a systemd user service I expect that the unit file gets deleted (which is currently working) and that the service get stopped.


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.59, NixOS, 19.03.173144.973a2705351 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(tobias): `"home-manager"`
 - channels(root): `"nixos-19.03.173144.973a2705351"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - programs.nm-applet
  - programs.xss-lock
  - services.unclutter-xfixes
```
There are probably more module affected by this problem, but these are the ones I have tested.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65462
