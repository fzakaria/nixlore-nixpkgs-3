From: "nbr" <nbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearchPlugins: add analysis-icu plugin
Date: Wed, 16 Oct 2019 15:07:48 +0000
Message-ID: <71235.rc335536156@nixpkgs.nixlore.dev>
In-Reply-To: <71235.patch.c1e376e4f906@nixpkgs.nixlore.dev>
References: <71235@nixpkgs.nixlore.dev> <71235.patch.c1e376e4f906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71235#discussion_r335536156
X-GitHub-Login: nbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
> @@ -17,6 +17,9 @@ let
>      stdenv.mkDerivation (a // {
>        inherit installPhase;
>        dontUnpack = true;
> +      # Work around the "unpacker appears to have produced no directories"
> +      # case that happens when the archive doesn't have a subdirectory.
> +      setSourceRoot = "sourceRoot=`pwd`";

Copied from `pkgs/tools/misc/ent/default.nix`
