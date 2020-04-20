From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/programs.npm: Fix rebuild of nixos system
Date: Mon, 20 Apr 2020 03:30:20 +0000
Message-ID: <85581.rc411069548@nixpkgs.nixlore.dev>
In-Reply-To: <85581.rc411019659@nixpkgs.nixlore.dev>
References: <85581@nixpkgs.nixlore.dev> <85581.rc411019659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85581#discussion_r411069548
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/npm.nix b/nixos/modules/programs/npm.nix
> @@ -14,9 +14,9 @@ in
>        enable = mkEnableOption "<command>npm</command> global config";
> 
>        package = mkOption {
> -        type = types.path;
> +        type = types.path or null;
>          description = "The npm package version / flavor to use";
> -        default = pkgs.nodePackages.npm;
> +        default = if hasAttr "npm" pkgs.nodePackages then pkgs.nodePackages.npm else null;

Did like you said, as @doronbehar suggested the same fix in the comments on PR.
