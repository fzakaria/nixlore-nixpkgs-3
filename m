From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sudo: define extra rules in Nix language
Date: Tue, 16 Jan 2018 09:19:00 +0000
Message-ID: <33905.rc161697144@nixpkgs.nixlore.dev>
In-Reply-To: <33905.rc161589782@nixpkgs.nixlore.dev>
References: <33905@nixpkgs.nixlore.dev> <33905.rc161589782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33905#discussion_r161697144
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
> @@ -47,6 +63,80 @@ in
>          '';
>      };
> 
> +    security.sudo.extraRules = mkOption {
> +      description = ''
> +        Define specifc rules to be in the <filename>sudoers</filename> file.
> +      '';
> +      default = [];

@adisbladis Psst, fixed it in a new commit. :)
