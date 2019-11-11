From: "atopuzov" <atopuzov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Mon, 11 Nov 2019 18:58:31 +0000
Message-ID: <68604.rc344859540@nixpkgs.nixlore.dev>
In-Reply-To: <68604.rc340364850@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.rc340364850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r344859540
X-GitHub-Login: atopuzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -0,0 +1,184 @@
> [...]
> +with lib;
> +
> +let
> +
> +  cfg = config.services.ttyd;
> +
> +  # Command line arguments for the ttyd daemon
> +  args = [ "--port" "${toString cfg.port}" ]

Thx. Fixed.
