From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redshift/geoclue/localtime: progress in fixing agent confusion
Date: Sun, 12 Aug 2018 22:16:08 +0000
Message-ID: <44820.rc209469506@nixpkgs.nixlore.dev>
In-Reply-To: <44820.patch.316669327c6c@nixpkgs.nixlore.dev>
References: <44820@nixpkgs.nixlore.dev> <44820.patch.316669327c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44820#discussion_r209469506
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -21,21 +25,42 @@ with lib;
> [...]
> +
> +    systemd.packages = [ package ];
> +  
> +    # this needs to run as a user service, since it's associated with the
> +    # user who is making the requests
> +    systemd.user.services = mkIf config.services.geoclue2.enableDemoAgent { 
> +      "geoclue-agent" = {
> +        description =  "Geoclue agent";

Extra space
