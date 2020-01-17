From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: 1.8.8 -> 1.11.0
Date: Fri, 17 Jan 2020 03:41:56 +0000
Message-ID: <77761.rc367756959@nixpkgs.nixlore.dev>
In-Reply-To: <77761.patch.9f9754ca9979@nixpkgs.nixlore.dev>
References: <77761@nixpkgs.nixlore.dev> <77761.patch.9f9754ca9979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77761#discussion_r367756959
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -1,82 +1,35 @@
> [...]
> -    cp ../bin/synergys $out/bin
> -    cp ../bin/synergyd $out/bin
> +    mkdir -p $out
> +    cp -r bin $out
>    '';
>  
> -  doCheck = true;
> -  checkPhase = "../bin/unittests";

Not running the tests any more?
