From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packageOverrides no longer respected by aliases
Date: Mon, 05 Sep 2016 18:10:05 +0000
Message-ID: <18316.c244794405@nixpkgs.nixlore.dev>
In-Reply-To: <18316@nixpkgs.nixlore.dev>
References: <18316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18316#issuecomment-244794405
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I left a comment on https://github.com/NixOS/nixpkgs/commit/ba70ce28ae4032a4674634c2a00615f7a0908357#commitcomment-18902806 .

The easiest solution for the release would be to revert to patches that made these aliases, and add a test to ensure that aliases are expected to alias the overwritten packages, and not the original packages.

To solve this issue, we would either have to move `aliases.nix` after customOverride, or maybe add a second fix-point to resolve dependencies separately.
