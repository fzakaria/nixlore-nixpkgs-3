From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_octave:_4.0.1_=E2=86=92_4.0.3_(+_portaudio_dep)?=
Date: Sun, 06 Nov 2016 23:33:39 +0000
Message-ID: <20227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20227
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

1. Version bump.

1. Previously, sound playback did not work:

```
% nix-shell -p octave
$ octave
GNU Octave, version 4.0.1
octave:1> audiodevinfo
error: portaudio not found on your system and thus audio functionality is not present
```

Now it does:

```
% nix-shell -p octave
$ octave
GNU Octave, version 4.0.3
octave:1> audiodevinfo
ans =
  scalar structure containing the fields:
[…]
```

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`) — *they have automatic tests*
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20227
base-commit: b1df5bf89b641f4e7f7538e460df69ee177dfa7b
