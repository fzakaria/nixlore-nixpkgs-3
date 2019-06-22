From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wordpress: create module to replace the httpd subservice
Date: Sat, 22 Jun 2019 10:35:57 +0000
Message-ID: <62175.rc296441735@nixpkgs.nixlore.dev>
In-Reply-To: <62175.patch.aa05aad47029@nixpkgs.nixlore.dev>
References: <62175@nixpkgs.nixlore.dev> <62175.patch.aa05aad47029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62175#discussion_r296441735
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -0,0 +1,363 @@
> [...]
> +      };
> +    };
> +in
> +{
> +  # interface
> +  options = {
> +    services.wordpress = mkOption {
> +      type = types.attrsOf (types.submodule (siteOpts { inherit lib; }));

No need to pass in `lib` here, you can use `types.attrsOf (types.submodule siteOpts)` directly. This way you can also get the name of the attribute in the argument list of the submodule
