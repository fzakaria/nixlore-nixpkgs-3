From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kent: init at 394
Date: Thu, 24 Sep 2020 04:55:14 +0000
Message-ID: <81550.rc494038221@nixpkgs.nixlore.dev>
In-Reply-To: <81550.patch.a6f124f57b0f@nixpkgs.nixlore.dev>
References: <81550@nixpkgs.nixlore.dev> <81550.patch.a6f124f57b0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81550#discussion_r494038221
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kent/default.nix b/pkgs/applications/science/biology/kent/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    cp $NIX_BUILD_TOP/lib/jkOwnLib.a $out/lib
> +    cp $NIX_BUILD_TOP/lib/jkweb.a $out/lib
> +    cp $NIX_BUILD_TOP/bin/x86_64/* $out/bin
> +  ''; 
> +
> +  meta = with stdenv.lib; {
> +    description = "UCSC Genome Bioinformatics Group's suite of biological analysis tools, i.e. the kent utilities";
> +    license = licenses.mit;

Based on the discussion it should be `licenses.unfree`. Which is fine to include in nixpkgs, but it will not be built by hydra or be in the cache.
