From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: set secure_path with root-installed software only
Date: Wed, 03 Jul 2019 12:31:48 +0000
Message-ID: <64209.rc299930448@nixpkgs.nixlore.dev>
In-Reply-To: <64209.rc299924023@nixpkgs.nixlore.dev>
References: <64209@nixpkgs.nixlore.dev> <64209.rc299924023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64209#discussion_r299930448
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
> @@ -42,6 +42,37 @@ in
>          '';
>      };
>  
> +    security.sudo.enableSecurePath = mkOption {
> +      type = types.bool;
> +      default = true;

+1, since it can be overridden with extraRules anyway.
