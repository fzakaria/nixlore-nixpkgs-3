From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] ffmpeg(and -full) updates, use SDL2 instead of SDL for versions >3.2
Date: Sun, 23 Apr 2017 01:59:02 +0000
Message-ID: <25132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25132
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
ffmpeg released version 3.3 recently so this updates both ffmpeg and ffmpeg-full, this PR also addresses issue #24658 

ffmpeg-full had 2 options removed, '--enable-memalign-hack' and '--enable-x11grab'.

x11grab was deprecated and removed in favor of libxcb, the memalign hacks configure option was fully removed from ffmpeg

as a side note, should older ffmpeg 3.x releases get removed?
###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25132
base-commit: e1244f6e8a34ce7d0c96fce398e02938bc4f13d5
