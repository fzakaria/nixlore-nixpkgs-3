From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 15 Feb 2019 04:49:31 +0000
Message-ID: <51733.rc257103596@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.7f7209ef9ad1@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.7f7209ef9ad1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r257103596
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -140,7 +149,8 @@ in
>    ###### implementation
>  
>    config = mkIf cfg.enable (mkMerge [{
> -      environment.systemPackages = [ cfg.package ];
> +      environment.systemPackages = [ cfg.package ]
> +        ++ (optional cfg.enableNvidia pkgs.nvidia-docker);

Nitpicks: no parens needed on this line
