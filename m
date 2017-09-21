From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireshark doesn't run from nix-shell
Date: Thu, 21 Sep 2017 11:31:01 +0000
Message-ID: <29638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29638
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After compiling wireshark in a nix-shell, if you try to run the binary, it can't find libwscodec, a wireshark-specific library. 
I solved it in an overlay via:
```
    postBuild = ''
      export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:./run"
      '';
```
but I dunno if it's the correct way to solve it in the derivation ? 

## Technical details
nixos-version=18.03.git.b20fbd0 (Impala)
nix version: nix-env (Nix) 1.11.15
Nixpkgs version: "18.03.git.3ee05700e6"
sandboxing disabled

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29638
