From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Experience trying to update nodePackages
Date: Mon, 07 Oct 2019 12:29:48 +0000
Message-ID: <70621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70621
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I tried to add my first npm program to nixpkgs (https://github.com/sharkdp/insect).

My first first try `pkgs/development/node-packages/generate.sh` failed I was in the wrong folder. I think this could be fixed with a similar approach as in maintainers/scripts/update-luarocks-packages (i.e., call a shell.nix that can exports the path to the folder).

My 2nd try failed with
```
http 503 https://registry.npmjs.org/@node-red%2Fruntime
Error: Registry returned 503 for GET on https://registry.npmjs.org/@node-red%2Fruntime: No frontdoor hosts available
```
I tried to rerun the script but it failed because it could not find node-env.nix. It appears that the first thing generate.sh does is to remove node-env.nix so if the call fails, you can't rerun it without restauring that file (`git checkout channels/nixos-unstable -- node-env.nix`). Doing the operations in a temporary folder via `mktemp`, and updating the node-env.nix only on success could prevent that.

I've reran several times since then but everytime my ./generate.sh calls fail on a different package but iwth the same error:
```
http 503 https://registry.npmjs.org/@ionic%2Futils-fs
Error: Registry returned 503 for GET on https://registry.npmjs.org/@ionic%2Futils-fs: No frontdoor hosts available
```

I don't know if there is a knob that could help node be more tolerant to `No frontdoor hosts available` errors ?

Using nixos-unstable

CC @svanderburg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70621
