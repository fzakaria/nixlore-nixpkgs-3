From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: clean up old versions of packages
Date: Fri, 14 Jul 2017 09:21:17 +0000
Message-ID: <25375.c315313691@nixpkgs.nixlore.dev>
In-Reply-To: <25375@nixpkgs.nixlore.dev>
References: <25375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25375#issuecomment-315313691
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will you cleanup `pkgs/top-level/python-packages.nix` too?
* [Expressions for Python libraries are supposed to be in `pkgs/development/python-modules/<name>/default.nix`.](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L3)
* `buildPythonPackage` should be replaced by `callPackage`

Which one of following should be use ?
*  mypackage = callPackage ../development/python-modules/mypackage.nix { };
*  mypackage = callPackage ../development/python-modules/mypackage/default.nix { };

I would love to help on this, should I make PR incrementally while working on some packages and refer to this issue?
