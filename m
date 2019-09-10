From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Tue, 10 Sep 2019 09:11:38 +0000
Message-ID: <68014.rc322633161@nixpkgs.nixlore.dev>
In-Reply-To: <68014.rc321939777@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.rc321939777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r322633161
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mkldnn/default.nix b/pkgs/development/libraries/mkldnn/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +  outputs = [ "out" "dev" "doc" ];
> +  patches = [ (substituteAll {
> +    src = ./bash-to-sh.patch;
> +    inherit bash;
> +  }) ];
> +
> +  nativeBuildInputs = [ cmake ];

I'm slightly confused, should this have blas as an input?
