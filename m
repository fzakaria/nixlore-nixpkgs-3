From: "ravloony" <ravloony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] staytus, staytus-module: init at 2017-11-08
Date: Tue, 14 Nov 2017 16:29:43 +0000
Message-ID: <31475.rc150886789@nixpkgs.nixlore.dev>
In-Reply-To: <31475.rc150882311@nixpkgs.nixlore.dev>
References: <31475@nixpkgs.nixlore.dev> <31475.rc150882311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31475#discussion_r150886789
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

That would be much better, yes. Could you share an example of how to handle that at the receiving end? I just use unpackFile at the moment.
