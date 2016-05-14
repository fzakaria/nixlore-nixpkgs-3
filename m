From: "bkase" <bkase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] racerd: init at 0.1.1
Date: Sat, 14 May 2016 05:15:02 +0000
Message-ID: <15444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15444
X-GitHub-Login: bkase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Needed for YouCompleteMe Rust support. See #12330 

You also have to tell YouCompleteMe where rust's source is located if you want standard-lib support. See this snippet from my vimrc:

```
" YouCompleteMe's rust completion needs src path
" TODO: It would be better if YouCompleteMe or racerd did this automatically
let g:ycm_rust_src_path = '${rustPlatform.rustc.src}/src'
```

any advice on how to include this information in the `nix` derivation for this package would be appreciated

cc @jagajaga

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15444
base-commit: 77022120f710b6640606282450420cadbbb2d2ca
