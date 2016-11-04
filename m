From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] types: loeOf -> listOf
Date: Fri, 04 Nov 2016 04:47:18 +0000
Message-ID: <20145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20145
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

First step to deprecate `loeOf`.

https://github.com/NixOS/nixpkgs/pull/19670#issuecomment-257372127

@aszlig 
The taskserver module was using `with types; loeOf (either (enum ["all" "none"]) str);` but as `enum ["all" "none"]` is included in `str`, it is equivalent to `loeOf str`.  
So this was changed into `either str (listOf str)`.

cc @nbp @groxxda 

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] OS X
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20145
base-commit: 5ee9bab301d4f01366577d081cf1e332dba65ba6
