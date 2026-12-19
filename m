From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: np2kai
Date: Sat, 19 Dec 2026 19:45:23 +0000
Message-ID: <604772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604772
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219194523.M0xaMsQpy7KIqw71EZhxQPK1PRARLSvCWW1_TYjZ48s@z>

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

Build `np2kai` on 26.11.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
[  0%] Building C object CMakeFiles/sdlnp2kai_sdl2.dir/pccore.c.o
/build/source/pccore.c:228:33: warning: braces around scalar initializer
  228 |                                 {{3, 2}, {3, 2}, {3, 2}},
      |                                 ^
/build/source/pccore.c:228:33: note: (near initialization for 'np2cfg.vf1_profile[1][0]')
/build/source/pccore.c:228:38: warning: excess elements in scalar initializer
  228 |                                 {{3, 2}, {3, 2}, {3, 2}},
      |                                      ^
/build/source/pccore.c:228:38: note: (near initialization for 'np2cfg.vf1_profile[1][0]')
/build/source/pccore.c:228:33: warning: braces around scalar initializer
  228 |                                 {{3, 2}, {3, 2}, {3, 2}},
      |                                 ^
/build/source/pccore.c:228:33: note: (near initialization for 'np2cfg.vf1_profile[1][1]')
/build/source/pccore.c:228:46: warning: excess elements in scalar initializer
  228 |                                 {{3, 2}, {3, 2}, {3, 2}},
      |                                              ^
/build/source/pccore.c:228:46: note: (near initialization for 'np2cfg.vf1_profile[1][1]')
/build/source/pccore.c:228:33: warning: braces around scalar initializer
  228 |                                 {{3, 2}, {3, 2}, {3, 2}},
      |                                 ^
/build/source/pccore.c:228:33: note: (near initialization for 'np2cfg.vf1_profile[1][2]')
/build/source/pccore.c:228:54: warning: excess elements in scalar initializer
  228 |                                 {{3, 2}, {3, 2}, {3, 2}},
      |                                                      ^
/build/source/pccore.c:228:54: note: (near initialization for 'np2cfg.vf1_profile[1][2]')
/build/source/pccore.c:228:50: warning: excess elements in array initializer
  228 |                                 {{3, 2}, {3, 2}, {3, 2}},
      |                                                  ^
/build/source/pccore.c:228:50: note: (near initialization for 'np2cfg.vf1_profile[1]')
/build/source/pccore.c:230:41: warning: braces around scalar initializer
  230 |                                         {{1, 1, 0, 0, 0, 0, 0, 0}, {0, 0, 0, 0, 0, 0, 0, 0}, {0, 0, 0, 0, 0, 0, 0, 0}},
      |                                         ^
/build/source/pccore.c:230:41: note: (near initialization for 'np2cfg.vf1_profile[2][0]')
/build/source/pccore.c:230:41: error: braces around scalar initializer
/build/source/pccore.c:230:41: note: (near initialization for 'np2cfg.vf1_profile[2][0]')
/build/source/pccore.c:230:46: warning: excess elements in scalar initializer
  230 |                                         {{1, 1, 0, 0, 0, 0, 0, 0}, {0, 0, 0, 0, 0, 0, 0, 0}, {0, 0, 0, 0, 0, 0, 0, 0}},
      |                                              ^
/build/source/pccore.c:230:46: note: (near initialization for 'np2cfg.vf1_profile[2][0]')
/build/source/pccore.c:230:49: warning: excess elements in scalar initializer
  230 |                                         {{1, 1, 0, 0, 0, 0, 0, 0}, {0, 0, 0, 0, 0, 0, 0, 0}, {0, 0, 0, 0, 0, 0, 0, 0}},
      |                                                 ^
[...]
```

### Additional context

Pulls in GTK2, so:
```
  problems.handlers = { 
    "gtk+".broken = "warn";
  };  
```

Backporting the removal of the GTK2 frontend would mean:

- different config location
- less features (no scaling, no virtual keyboard for hitting missing keys/modifiers)
- audio buffer issues (things sounds noticeably worse)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.7, NixOS, 26.11 (Zokor), 26.11.937.dd3cfcafd316`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/puna/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/puna/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/puna/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/pf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ii0lk8zs0fglgj2vmv3g0yl0cvmay6a6-lix-2.95.4/share`
 - channels(bt1cn): `"unstable"`
 - channels(root): `"nixos-26.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@iedame (adopted it in https://github.com/NixOS/nixpkgs/commit/a3ef3b481144f1c1cac72b330b74c4301e6ddc14 on unstable) :)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604772
