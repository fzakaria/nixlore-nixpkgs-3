From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: more fixes to tests
Date: Wed, 18 Jul 2018 01:51:05 +0000
Message-ID: <43700.rc203231177@nixpkgs.nixlore.dev>
In-Reply-To: <43700.patch.5a4780381589@nixpkgs.nixlore.dev>
References: <43700@nixpkgs.nixlore.dev> <43700.patch.5a4780381589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43700#discussion_r203231177
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librdf/default.nix b/pkgs/development/libraries/librdf/default.nix
> @@ -1,5 +1,6 @@
>  { stdenv, fetchurl, pkgconfig, autoreconfHook
>  , librdf_raptor2, ladspaH, openssl, zlib
> +, doCheck ? stdenv.config.doCheckByDefault or false, ladspaPlugins

I don't really like having this here. Would it be possible to avoid the conditional and always patch like we are potentially going to run the tests?
