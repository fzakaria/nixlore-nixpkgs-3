From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add the selectorFunction type
Date: Tue, 07 Aug 2018 22:44:29 +0000
Message-ID: <44601.c411226577@nixpkgs.nixlore.dev>
In-Reply-To: <44601@nixpkgs.nixlore.dev>
References: <44601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44601#issuecomment-411226577
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we should avoid having function as NixOS option. While this might make our life simpler to think in terms of functions, not everybody has a degree in functional programming, and we should not require as much from our users. If you disagree, you are free to have your own modules outside of NixOS, or to use one of the following suggestions:

For all the uses cases mentioned here, a simpler alternative is to add an overlay to add the set of packages out of which compatible packages can be extracted, such as `pkgs.ihaskellPkgs.*` or `pkgs.xmonadPkgs.*`.  `pkgs` is the attribute set from which users are expected to take packages out of, not any argument given to any option as argument. Arguments of function are not extensible with the module system. On the other hand, `pkgs` packages are modular, to the extend that overlays are ordered properly.

Another option, is to create an attribute set which contains the packages to be used as argument, like we do with `system.build` (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/top-level.nix#L144). However, such attribute set as the same limitation as function argument as not being extensible.

Sorry, if this answer is not what you had expected, but until I see these alternative fail (i-e not being as expressive or more), I will consider this answer to be final.
