From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Tue, 07 May 2019 12:52:43 +0000
Message-ID: <51947.rc281612675@nixpkgs.nixlore.dev>
In-Reply-To: <51947.rc275467809@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.rc275467809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r281612675
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -0,0 +1,77 @@
> [...]
> +      type = types.int;
> +      default = 9000;
> +      description = "TCP port to listen on for http connections.";
> +    };
> +
> +    extraConfig = mkOption {
> +      default = {};
> +      type = types.attrs;

I'll consider this once the RFC is accepted. I don't think this affects `thelounge` a bunch though because the surface area of configuration managed in the service definition is pretty small.
