From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slow nixos-rebuild (1h+) for XMonad
Date: Tue, 23 Jan 2018 23:05:34 +0000
Message-ID: <34208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34208
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've installed Nixos about 6 months ago or so, a week ago I tried running `nixos-rebuild --upgrade switch`  and I swear it got to nearly an hour and was still not done.

I've run it again today, about 30 minutes have passed (and still going...) the output can be viewed here: https://github.com/chrissound/nixconfig/blob/master/stderrnix.txt

How can I diagnose why this is taking so long? 

My nix configuration files can also be found in that repo. In addition I also have installed many programs via `nix-env -i example` - if this potentially has any impact?


```
nix-shell -p nix-info --run "nix-info -m" --show-trace
error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘shell’ at /nix/store/fpvbcxgqirhzb131gkqy7y0ay29dbpqz-nixos-17.03.1947.d77e0969a78/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating ‘optionals’ at /nix/store/fpvbcxgqirhzb131gkqy7y0ay29dbpqz-nixos-17.03.1947.d77e0969a78/nixos/lib/lists.nix:185:21, called from /nix/store/fpvbcxgqirhzb131gkqy7y0ay29dbpqz-nixos-17.03.1947.d77e0969a78/nixos/pkgs/stdenv/generic/default.nix:271:16:
while evaluating ‘chooseDevOutputs’ at /nix/store/fpvbcxgqirhzb131gkqy7y0ay29dbpqz-nixos-17.03.1947.d77e0969a78/nixos/lib/attrsets.nix:463:22, called from /nix/store/fpvbcxgqirhzb131gkqy7y0ay29dbpqz-nixos-17.03.1947.d77e0969a78/nixos/pkgs/stdenv/generic/default.nix:228:22:
undefined variable ‘nix-info’ at (string):1:66
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34208
