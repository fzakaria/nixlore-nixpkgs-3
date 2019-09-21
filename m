From: "atopuzov" <atopuzov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Sat, 21 Sep 2019 10:43:07 +0000
Message-ID: <68604.rc326855803@nixpkgs.nixlore.dev>
In-Reply-To: <68604.rc326784797@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.rc326784797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r326855803
X-GitHub-Login: atopuzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -0,0 +1,202 @@
> [...]
> +
> +let
> +
> +  cfg = config.services.ttyd;
> +
> +  # Command line arguments for the ttyd daemon
> +  args = [ "--port ${toString cfg.port}" ]
> +         ++ optional (cfg.socket != null) "--interface ${cfg.socket}"

Yup, much better. Thanks. Fixed.
