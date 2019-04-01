From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.gnupg: Support setting the gnupg program
Date: Mon, 01 Apr 2019 15:44:03 +0000
Message-ID: <57782.rc270931996@nixpkgs.nixlore.dev>
In-Reply-To: <57782.patch.c0deb007fcf1@nixpkgs.nixlore.dev>
References: <57782@nixpkgs.nixlore.dev> <57782.patch.c0deb007fcf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57782#discussion_r270931996
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -11,6 +11,14 @@ in
>  {
>  
>    options.programs.gnupg = {
> +    package = mkOption {
> +      type = types.path;
> +      default = pkgs.gnupg;

You need to add `defaultText = "pkgs.gnupg";`
