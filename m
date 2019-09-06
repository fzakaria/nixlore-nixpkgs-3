From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Fri, 06 Sep 2019 21:56:44 +0000
Message-ID: <57123.c529027817@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-529027817
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A problem with this is that this doesn't give you the full power of overlays. I think with how it's defined right now, it's impossible to do multiple changes to the same attribute in different `packageOverrides`, which standard overlays support. However it might be possible to weave the different layers of the overlays through the merge function, so this can maybe even gotten to work.

But a big problem with this I'm just seeing is that this will be very unnatural and maybe problematic for other package sets. E.g. suppose you want to override some python package in an overlay-style fashion and you decide to use this new way of defining `pythonPackageOverrides` in `config.nix`. What is `self` going to be then? Is it `python.pkgs`/`pythonPackages` or perhaps `python3Packages` because a different overlay changed the default or so? And maybe some program even wants a program-specific overlay, which doesn't get propagated to the `pkgs` the module receives, then the package set from `pkgs` would be very wrong.

I guess the thing I'm getting at here is that `pkgs` is a like a global variable, it's shared accross everything and it would be the only way to access the result of the `pkgs` fixed-point. Overlays in comparison have a locally scoped `self`, which allows it to be much more flexible. And the `self: super:` structure lends itself well to uses outside of the module system too, see `lib.makeExtensible` and co.
