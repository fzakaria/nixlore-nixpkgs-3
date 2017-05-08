From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Mark ghcjs as fixed
Date: Mon, 08 May 2017 19:57:12 +0000
Message-ID: <25624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25624
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`GHCJS` seems to be already be fixed, but not marked as unbroken. I plan on playing with it, so would like to be notified of further broken notifications (hence why I've added myself to the maintainers list)

cc @cstrahan @jwiegley

Original error: http://hydra.nixos.org/build/45110274
```
λ nixos ~ → nix-build '<nixpkgs>' -A haskell.compiler.ghcjs 
/nix/store/gp9zkvzs36kbzfrziqka82a2iik8cw0y-ghcjs-0.2.0
```
This was built off a hash close to master. The original error seems to be related to a broken test dependency of a boot library.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25624
base-commit: f80d78976409214ad54aa6282a7aa89aa094190c
