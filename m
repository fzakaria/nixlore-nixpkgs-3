From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redshift/geoclue/localtime: progress in fixing agent confusion
Date: Thu, 09 Aug 2018 16:20:48 +0000
Message-ID: <44820.rc208993629@nixpkgs.nixlore.dev>
In-Reply-To: <44820.patch.316669327c6c@nixpkgs.nixlore.dev>
References: <44820@nixpkgs.nixlore.dev> <44820.patch.316669327c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44820#discussion_r208993629
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -4,6 +4,10 @@
>  
>  with lib;
>  
> +let
> +  # the demo agent isn't built by default, but we need it here
> +  package = pkgs.geoclue2.override { withDemoAgent = true; };

Can it be set to `config.services.geoclue2.enableDemoAgent`?
