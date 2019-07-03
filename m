From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: set secure_path with root-installed software only
Date: Wed, 03 Jul 2019 12:16:48 +0000
Message-ID: <64209.rc299924023@nixpkgs.nixlore.dev>
In-Reply-To: <64209.patch.baa80f64564e@nixpkgs.nixlore.dev>
References: <64209@nixpkgs.nixlore.dev> <64209.patch.baa80f64564e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64209#discussion_r299924023
X-GitHub-Login: edolstra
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

Options considered harmful. If we do this, it should not be an option IMHO. Random variability between NixOS systems should be avoided.
