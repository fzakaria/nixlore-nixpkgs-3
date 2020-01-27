From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Add `types.secretPath`
Date: Mon, 27 Jan 2020 22:38:45 +0000
Message-ID: <78640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
NixOS modules currently have no way to declare a path option as a secret. Using `types.path` in no way prevents people from putting secrets in the Nix store (you can prevent it only for path literals like `/run/keys/foo` by setting `apply = toString`, which I've been suggesting for some time).

This PR solves this problem by introducing `types.secretPath` which is a type that prevents assignments to values in the Nix store. Along with it comes the function `lib.secretInNixStore`, which explicitly imports a secret into the Nix store, and is the only way to get around the checks in `secretPath`. This is for scenarios where you don't care about a secret being in the Nix store.

On the side this also introduces `lib.strings.validDerivationName` for generating a valid derivation name from a potentially invalid one.

###### Things done

- [ ] Go through the code to do some cleaning up, making sure the comments are all up-to-date
- [ ] Added tests, ideally including ones that verify secrets aren't imported unless `secretInNixStore` is used
- [ ] Added documentation
- [ ] Go through NixOS modules to replace `types.path` with `types.secretPath` where appropriate
- [ ] Ideally make sure that the `_secretInNixStore` attribute doesn't end up in the nix store. This doesn't matter much since the secret is already in the store, but we shouldn't help an attacker by letting them know which files are secrets and which aren't

Ping @Profpatsch @rycee @roberth

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78640
base-commit: 40f3bf66f6117de01a5f7278baa87090b4f984a1
