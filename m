From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Make all usage of python2Packages explicit
Date: Wed, 08 May 2019 16:19:22 +0000
Message-ID: <61142.c490552964@nixpkgs.nixlore.dev>
In-Reply-To: <61142@nixpkgs.nixlore.dev>
References: <61142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61142#issuecomment-490552964
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may be better to do simple `s/pythonPackages/python2Packages/` inside every of the affected `some-package.nix` (instead of `callPackage`-overriding at call-sites like `all-packages.nix`)

I think I'll rebase this on https://github.com/NixOS/nixpkgs/pull/61139 and use `python2Packages.callPackage` so we are guaranteed to get the correct `python`/`pythonPackages` attributes in every derivation.
