From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: add hoogleLocal
Date: Thu, 08 Dec 2016 16:45:30 +0000
Message-ID: <21002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21002
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs in `hoogle.nix` intend for it to be in the packageset as `hoogleLocal`
and that also makes a lot of sense from a user perspective.

`packages` is not a function `HaskellPackages -> [Package]`, but that is good,
because that way it can be used e.g. to merge package databases from other
versions of the packageset.

Another way to do it would be: make it a function

```nix
let hoogleWith = packages: callPackage ./hoogle.nix { inherit packages; };
```

@peti, what do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21002
base-commit: 146126e39ae7918228582f00ea9bb9799bdc06c0
