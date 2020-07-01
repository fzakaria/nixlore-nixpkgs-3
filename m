From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Wed, 01 Jul 2020 11:06:38 +0000
Message-ID: <82920.rc448288503@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r448288503
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,339 @@
> [...]
> +          extraConfig = ''
> +            ssi on;
> +          '';
> +        };
> +        locations."/http-bind" = {
> +          proxyPass = "http://localhost:5280/http-bind";
> +          extraConfig = ''
> +            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;

This header is set twice on systems where the recommendedProxySettings are enabled. Not sure if it is a problem, but it might be nicer to either not use the proxyPass attribute, or enable recommendedProxySettings instead of setting it in extraConfig.
