From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: export `haskellBuildInputs`
Date: Mon, 12 Dec 2016 13:49:32 +0000
Message-ID: <21097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21097
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In certain cases one needs the buildInputs of a package to be available, e.g.
for constructing a hoogle database (of which the provided ghc.withHoogle is a
special case).

Example:

`hoogleLocal { packages = haskellPackage.somePkg.haskellBuildInputs; }`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21097
base-commit: 09fecd18b2ebf7d309478b90965110b1f02f4650
