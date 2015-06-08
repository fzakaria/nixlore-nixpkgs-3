From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Explicit version attributes
Date: Mon, 08 Jun 2015 03:48:31 +0000
Message-ID: <8214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8214
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tons of packages already do something along the lines of

``` nix
zomgPackage rec {
  version = "1.4.5";
  name = "foo-${version}';
}
```

Unfortunately, `nix-env` and friends are jumping through hoops with poor heuristics for what makes a package name and what's a version. Can we just make `version` into an optional field that `nix-env` will pay attention to if present? Then we can slowly start transitioning all packages to the new system and eventually stop telling people not to put hyphens in their versions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8214
