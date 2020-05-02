From: "kasimon" <kasimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sooperlooper: Add alsa library build dependency
Date: Sat, 02 May 2020 18:43:49 +0000
Message-ID: <86607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86607
X-GitHub-Login: kasimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently, sooperlooper is built without alsa support:

    checking alsa/asoundlib.h usability... no
    checking alsa/asoundlib.h presence... no
    checking for alsa/asoundlib.h... no

This causes sooperlooper to have no midi ports, which prevents it from being controlled by a hardware midi controller.

###### Things done

This change adds alsaLib as a build dependency. With this change the package is build with support for alsa midi ports.

This is my very first nixpkgs pull request, if anything is suboptimal I will happily fix it. Just give me a note.

I have built and tested the package on nixOS 20.03 without problems. The change should not affect any other package.

- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86607
base-commit: f4558a9ac3fecd88fe3886b80a6c51903f60a64c
