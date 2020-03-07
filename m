From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Introduce `networking.hostFiles` option
Date: Sat, 07 Mar 2020 01:14:01 +0000
Message-ID: <81945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81945
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
When blocklists are built with a derivation, using `extraHosts` would
require IFD (import-from-derivation), since the result of the derivation needs to be converted to
a string again.

By introducing this option no IFD is needed for such use-cases, since
the fetched files can be assigned directly.

A second commit changes the cjdns module to use this new option so no IFD is needed. A third commit just fixes a doc rendering issue in the cjdns module.

This change will be useful for https://github.com/NixOS/nixpkgs/pull/80113 as well, so ping @pasqui23 

Ping @oxij @regellosigkeitsaxiom for the networking module

Ping @ehmry @joachifm for related issues https://github.com/NixOS/nixpkgs/issues/20422 and https://github.com/NixOS/nixpkgs/pull/21592

###### Things done

- [x] Built `nix-build nixos --arg configuration ./config.nix -A config.environment.etc.hosts.source` before and after this change, making sure nothing changes, even with `extraHosts` and `services.cjdns` enabled (and configured).
- [x] Built the docs with `nix-build nixos/release.nix -A manualHTML.x86_64-linux` successfully

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81945
base-commit: eea3542153fec1cf1ec075db3361e1aad7086bcb
