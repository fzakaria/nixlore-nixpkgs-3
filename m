From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearchPlugins: add analysis-icu plugin
Date: Sun, 23 Feb 2020 02:38:19 +0000
Message-ID: <71235.rc382958430@nixpkgs.nixlore.dev>
In-Reply-To: <71235.patch.c1e376e4f906@nixpkgs.nixlore.dev>
References: <71235@nixpkgs.nixlore.dev> <71235.patch.c1e376e4f906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71235#discussion_r382958430
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
> @@ -18,6 +18,9 @@ let
>        inherit installPhase;
>        pname = "elasticsearch-${pluginName}";
>        dontUnpack = true;
> +      # Work around the "unpacker appears to have produced no directories"
> +      # case that happens when the archive doesn't have a subdirectory.
> +      setSourceRoot = "sourceRoot=`pwd`";

```suggestion
      setSourceRoot = "sourceRoot=$(pwd)";
```

I generally don't prefer to use backticks https://stackoverflow.com/questions/9449778/what-is-the-benefit-of-using-instead-of-backticks-in-shell-scripts
