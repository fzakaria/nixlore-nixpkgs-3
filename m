From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Mon, 15 Apr 2019 17:32:54 +0000
Message-ID: <51947.rc275467809@nixpkgs.nixlore.dev>
In-Reply-To: <51947.patch.37a2f058ed7e@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.patch.37a2f058ed7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r275467809
X-GitHub-Login: infinisil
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

This would be a potential candidate for NixOS/rfcs#42, but that's unfortunately not yet accepted. Having the type as `types.attrs` here makes merging fail for nested values.
