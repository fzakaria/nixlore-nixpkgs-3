From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packages with a string instead of a list as maintainers
Date: Tue, 03 Jan 2017 12:35:38 +0000
Message-ID: <21610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21610
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I just found that  at least 11 packages that break the assumption that `pkg.meta.maintainers` is a list of strings.There could be more in packages that do not evaluate and/or are broken.

Not sure if that this is something that should be allowed. It might break automated tooling (or at least add extra complexity that is just needed for these packages)

### Steps to reproduce
```nix
#usage: 
# nix-instantiate  --strict --json --eval ./detect-non-list-maintainers.nix | $(nix-build '<nixpkgs>' -A jq)/bin/jq

with (import <nixpkgs> {});
with lib;

let 
  filter = k: v: 
  let
    evalResult = builtins.tryEval (
      if (builtins.typeOf v) == "set" && (builtins.hasAttr "meta" v) && (builtins.hasAttr "maintainers" v.meta) 
      then if (builtins.typeOf v.meta.maintainers) == "list"
           then false
           else true
      else false
    );
  in
    if evalResult.success 
    then evalResult.value
    else false;
  nonListMaintainers = filterAttrs filter pkgs;
in
mapAttrs(k: v: v.meta.maintainers) nonListMaintainers
```
```
 nix-instantiate --eval --strict --json ./detect-non-list-maintainers.nix  | $(nix-build '<nixpkgs>' -A jq)/bin/jq
{
  "compton-git": "Ertugrul Söylemez <esz@posteo.de>",
  "elfutils": "Eelco Dolstra <eelco.dolstra@logicblox.com>",
  "iops": "David Kleuker <post@davidak.de>",
  "linux_mptcp": "Guillaume Maudoux <layus.on@gmail.com>",
  "multimc": "Michael Bishop <cleverca22@gmail.com>",
  "netcdffortran": "Bruno Bzeznik <Bruno@bzizou.net>",
  "pws": "Rafał Łasocha <me@swistak35.com>",
  "reckon": "mckean.kylej@gmail.com",
  "softhsm": "Michiel Leenaars <ml.software@leenaa.rs>",
  "synapse": "Matthias Herrmann <matthias.mh.herrmann@gmail.com>",
  "telegram-purple": "Arseniy Seroka <ars.seroka@gmail.com>"
}
```
## Technical details
Ran on nixos stable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21610
