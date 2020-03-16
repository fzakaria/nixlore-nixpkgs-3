From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teams: Not working outside desktop environments
Date: Mon, 16 Mar 2020 20:14:43 +0000
Message-ID: <82748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82748
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
teams application is not working due to lack of keyring on window manager users (or users which does not have an application to satisfy `org.freedesktop.secrets` dbus endpoint as internet claims).

Tried with enabling gnome-keyring but kept getting different errors, the original error is the first one:

- `Error: Unknown or unsupported transport “disabled” for address “disabled:”`
- `Failed to execute program org.freedesktop.secrets: No such file or directory`
- `No such interface “org.freedesktop.Secret.Collection”`

**To Reproduce**
Steps to reproduce the behavior:
1. Run: `nix run --ignore-environment -k DISPLAY -k XDG_RUNTIME_DIR -k XAUTHORITY -k LD_LIBRARY_PATH -f channel:nixpkgs-unstable -p teams`
2. Try to log in

**Expected behavior**
To be able to log in

**Screenshots**
When this screen is prompted to log in to organization, filling and clicking submit button spawns the error mentioned below
![image](https://user-images.githubusercontent.com/307899/76787492-718e8e00-67b9-11ea-92d1-8bbf121eb251.png)


**Additional context**
```
(node:10042) UnhandledPromiseRejectionWarning: Error: Unknown or unsupported transport “disabled” for address “disabled:”
(node:10042) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). (rejection id: 1)
(node:10042) [DEP0018] DeprecationWarning: Unhandled promise rejections are deprecated. In the future, promise rejections that are not handled will terminate the Node.js process with a non-zero exit code.
```

**Metadata**
Not sure related, since running it with nix-run:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.24, NixOS, 19.09.2260.3b9b10e49be (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2260.3b9b10e49be"`
 - channels(gurkan): `"home-manager-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82748
