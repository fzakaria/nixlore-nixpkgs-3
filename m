From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alacritty can't start with nvidia_x11 440.36
Date: Thu, 16 Jan 2020 01:14:25 +0000
Message-ID: <77798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77798
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since the nvidia_x11 update from 435.21 to 440.36 in https://github.com/NixOS/nixpkgs/pull/73167, Alacritty fails to start with
```
Alacritty encountered an unrecoverable error:

	Error creating GL context; Received multiple errors. Errors:
      `[OsError("Could not create EGL display object"), OsError("GL context creation failed")]`
```

**To Reproduce**
Steps to reproduce the behavior:
1. Have an nvidia graphics card
2. Run NixOS with `nvidia` as the video driver from a nixpkgs version that includes above PR
3. Run `alacritty`

No restarting/relogging is needed to have this fail

**Additional info**
The bug has been [observed on other distros](https://discourse.nixos.org/t/alacritty-crashs-right-after-launch/3049), but never on NixOS afaik.

I'm sure that above nvidia_x11 update causes the issue since reverting it in my system fixes it. I verified that this issue is present with both the default linux kernel and latest (`linuxPackages` and `linuxPackages_latest`). It also happens with Alacritty versions 0.3.3, 0.4.0 and 0.4.1, so the nvidia_x11 update seems to be the real culprit.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.11, NixOS, 20.03.git.da8e725 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - nixpkgs: `/etc/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: linuxPackages.nvidia_x11
```

Ping @eadwu @veprbl @baracoder @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77798
