From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/roundcube: add roundcube module
Date: Tue, 02 Oct 2018 10:20:53 +0000
Message-ID: <47655.rc221897365@nixpkgs.nixlore.dev>
In-Reply-To: <47655.patch.21e77206eba6@nixpkgs.nixlore.dev>
References: <47655@nixpkgs.nixlore.dev> <47655.patch.21e77206eba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47655#discussion_r221897365
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -0,0 +1,75 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.etc."roundcube/config.inc.php".text = cfg.extraConfig;
> +
> +    services.nginx.virtualHosts = {
> +      "roundcube" = {

You probably meant to use `${domain}` here.
