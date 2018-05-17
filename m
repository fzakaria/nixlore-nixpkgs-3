From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] programs/nix-index.nix: init module
Date: Thu, 17 May 2018 15:48:25 +0000
Message-ID: <40679.rc189008828@nixpkgs.nixlore.dev>
In-Reply-To: <40679.patch.ad6769578a62@nixpkgs.nixlore.dev>
References: <40679@nixpkgs.nixlore.dev> <40679.patch.ad6769578a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40679#discussion_r189008828
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-index.nix b/nixos/modules/programs/nix-index.nix
> @@ -0,0 +1,142 @@
> [...]
> +  # Wrap nix-locate to use cache
> +  nix-locate = pkgs.runCommand "nix-locate" {
> +    buildInputs = [pkgs.makeWrapper];
> +  } ''
> +mkdir -p $out/bin
> +makeWrapper ${pkgs.nix-index}/bin/nix-locate $out/bin/nix-locate \
> +  --add-flags "-d ${cache}"
> +  '';

is that indentation ok with nixpkgs style ? I tend to align 2 spaces right of the upper starting `''` so I wonder
