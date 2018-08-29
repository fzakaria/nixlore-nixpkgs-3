From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Remove meta.available checks
Date: Wed, 29 Aug 2018 01:16:53 +0000
Message-ID: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before these `meta.available` checks spread into Nixpkgs, `config.{allowBroken, allowUnfree, allowUnsupportedSystem}` only affected the visibility of packages: switching those config options to true just gave access to more packages without affecting the other ones. But with these sort of checks, those options will now affect hashes of packages:

````
nix-repl> with import ./. { system = "x86_64-darwin"; config.allowUnsupportedSystem = false; }; nix.outPath
"/nix/store/k6vdsvy6zk5ph9blm5dgdyz34dg1rfhx-nix-2.0.4"

nix-repl> with import ./. { system = "x86_64-darwin"; config.allowUnsupportedSystem = true; }; nix.outPath
"/nix/store/27qfxjnxpdflz58ign254afl9nliifj7-nix-2.0.4"
````

With the old way, if a (say) Darwin user would try to build some package and find it (or its dependencies) marked not supported/broken on Darwin, they could try to build the package with `config = { allowUnsupportedSystem = true; allowBroken = true; }` (or with the equivalent `NIXPKGS_ALLOW_*` env vars) to see if it would actually build or gauge how much there is to fix. All this without cloning Nixpkgs or editing any files in it.

With these `meta.available` checks in, the above can't be done reliably anymore because these checks will now enable some unwanted dependencies. As a practical example, trying the above on any package depending on Nix will always lead to build failure because it will now attempt to build libseccomp for Darwin and fail.

The old behaviour was useful. The new behaviour is insane. Hence remove these `meta.available` checks to restore what used to work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45727
base-commit: 46651b82b87318e37440c15a639d49ec05e79b79
