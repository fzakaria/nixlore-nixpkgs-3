From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: passff-host: incorrect location for Firefox native messaging host manifest
Date: Sat, 09 Nov 2019 04:09:30 +0000
Message-ID: <73090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73090
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The native messaging host manifest is installed into `/lib/mozilla/native-messaging-hosts/` but this path is nowhere to be found in mozilla's documentation which states that native messaging host manifests should be globally installed in `/usr/{lib,lib64,share}/mozilla/native-messaging-hosts/`.

**To Reproduce**
Steps to reproduce the behavior:
1. Install and configure pass
2. Install passff-host and the passff browser plugin in firefox
3. Open the passff extension, an error will appear saying it can't communicate with the native messaging host.

**Expected behavior**
I expect the passff extension to communicate with passff-host and show a list of available passwords.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.81, NixOS, 19.09.1098.821c7ed030b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73090
