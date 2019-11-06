From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mattermost-desktop: No GSettings schemas are installed on the system
Date: Wed, 06 Nov 2019 15:23:28 +0000
Message-ID: <72901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72901
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Received the following error on trying to open a filepicker from `mattermost-desktop`:
```
❯ ./result/bin/mattermost-desktop

(mattermost-desktop:9318): GLib-GIO-ERROR **: 10:04:01.635: No GSettings schemas are installed on the system
fish: “./result/bin/mattermost-desktop” terminated by signal SIGTRAP (Trace or breakpoint trap)
```

**To Reproduce**
Steps to reproduce the behavior:
1. open mattermost-desktop
2. go to a channel
3. try to upload a file

**Expected behavior**
Filepicker opens.

**Additional context**
Have tried adding `wrapGAppsHook`, problem persists.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.81, NixOS, 20.03pre200231.7827d3f4497 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre200231.7827d3f4497"`
 - channels(kyle): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72901
