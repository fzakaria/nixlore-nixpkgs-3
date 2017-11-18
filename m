From: "ravloony" <ravloony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] staytus, staytus-module: init at 2017-11-08
Date: Sat, 18 Nov 2017 17:59:29 +0000
Message-ID: <31475.rc151843044@nixpkgs.nixlore.dev>
In-Reply-To: <31475.rc150882311@nixpkgs.nixlore.dev>
References: <31475@nixpkgs.nixlore.dev> <31475.rc150882311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31475#discussion_r151843044
X-GitHub-Login: ravloony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/staytus.nix b/nixos/modules/services/monitoring/staytus.nix
> @@ -0,0 +1,370 @@
> [...]
> +      name = "staytus-${id}-${name}";
> +      buildInputs = [ pkgs.unzip ];
> +      buildCommand = ''
> +        mkdir -p $out
> +        cd $out
> +        unpackFile ${source}
> +      '';
> +  });

@Mic92 actually in this api, would it be possible to use local files as well as remote ones? Is there a local version of `fetchzip`, or is it compatible with relative paths?

Reason is, I am using this in nixops, and have my company theme in the same dir as the server nixops config, so I just use ./theme.zip.
