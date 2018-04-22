From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ape: init at 6.7-131003
Date: Sun, 22 Apr 2018 15:37:08 +0000
Message-ID: <36957.rc183241001@nixpkgs.nixlore.dev>
In-Reply-To: <36957.rc183240948@nixpkgs.nixlore.dev>
References: <36957@nixpkgs.nixlore.dev> <36957.rc183240948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36957#discussion_r183241001
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ape/apeclex.nix b/pkgs/applications/misc/ape/apeclex.nix
> @@ -0,0 +1,8 @@
> +{ stdenv, attemptoClex, callPackage }:
> +
> +callPackage ./. {
> +  pname = "ape-clex";
> +  lexicon = "${attemptoClex}/clex_lexicon.pl";
> +  description = "Parser for Attempto Controlled English (ACE) with a large lexicon (~100,000 entries)";

They are -- there are just two variations of the package, with the small lexicon and a larger one. Smaller lexicon is covered by LGPL, however, the larger one is GPL.
