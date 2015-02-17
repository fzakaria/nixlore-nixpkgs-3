From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: In Haskell packages, nix-build succeeds but nix-shell then evaluating the build phases fails
Date: Tue, 17 Feb 2015 18:30:57 +0000
Message-ID: <6401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6401
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still working on a minimal test case. Right now I can successfully reproduce with https://github.com/joelteon/joelt.io. In `shell.nix`, `shellHook` is set to (what I think is) the setup phases for Haskell module building. If I invoke `nix-shell`, I'm given [this](https://gist.github.com/joelteon/68784af1263e7519c9eb) (failing) output. If I change `shellHook` to `preBuild` in shell.nix and `nix-build shell.nix`, it successfully starts the REPL.
1. How does cabal know that exceptions 0.6.1 or 0.7 exist, for example?
2. Why doesn't the failure happen during nix-build?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6401
