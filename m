From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Mon, 14 Jan 2019 17:50:56 +0000
Message-ID: <41147.c454097627@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147#issuecomment-454097627
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I can't see benefits, except slightly more cleaner in some cases:

> progress updating integration with Nix 2.0

isn't it already a case? Or would it make `nix-build` to produce `nix build`-like progress bar?

> simplify bootstrapping of Nixpkgs (no more fetchurlBoot)

you've shown already it doesn't

> configure once, work everywhere with Nix’s netrc. Users behind corporate firewalls may need some special options and needing to change both nix.conf and NIX_CURL_FLAGS to get this to work. That’s a little unintuitive unless you know how Nixpkgs internals work w.r.t. Nix.

because this is a partial `fetchurl` replacement, it still won't work "in general case". Even 1 curl-fetchurl package can spoil a build.

Also, if it gets merged, it will deprecate things like `postFetch` and `urls`, because whenever one adds those, an objection will come: "but wait, this may break someone's setup with netrc!".

So, maybe it would make more sense to replace `fetchrul` with `builtins.fetchurl` only in places, that guarantee not to use any extended attribute (bundix/node2nix/mvn2nix/etc like you've described). Or deprecate extended attributes in Nixpkgs altogether? (unlikely, because we then would want to deprecate mirrors as well, which is no-no)

@bobvanderlinden @matthewbauer what do you think?
