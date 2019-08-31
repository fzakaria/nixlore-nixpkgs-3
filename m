From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add FPGA tools nMigen and Glasgow
Date: Sat, 31 Aug 2019 13:47:15 +0000
Message-ID: <67827.rc319724694@nixpkgs.nixlore.dev>
In-Reply-To: <67827.patch.44e8693bd86e@nixpkgs.nixlore.dev>
References: <67827@nixpkgs.nixlore.dev> <67827.patch.44e8693bd86e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67827#discussion_r319724694
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fx2/default.nix b/pkgs/development/python-modules/fx2/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  preInstall = ''
> +    mkdir -p $out/share/libfx2
> +    cp -R ../firmware/library/{.stamp,lib,include,fx2{rules,conf}.mk} \
> +      $out/share/libfx2
> +  '';
> +
> +  # installCheckPhase tries to run build_ext again

I'd add that there _are_ no tests anyway, else you'll get picky people like me seeing if they can enable them.
