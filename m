From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Fri, 20 Sep 2019 20:06:54 +0000
Message-ID: <68604.rc326784340@nixpkgs.nixlore.dev>
In-Reply-To: <68604.patch.6b3cc03b4550@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.patch.6b3cc03b4550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r326784340
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -0,0 +1,202 @@
> [...]
> +         ++ optional cfg.enableIPv6 "--ipv6"
> +         ++ optional cfg.enableSSL "--ssl-cert ${cfg.certFile} --ssl-key ${cfg.keyFile} --ssl-ca ${cfg.caFile}"
> +         ++ optional (cfg.logLevel != null) "--debug ${toString cfg.logLevel}"
> +
> +  ;
> +
> +  # Command to start ttyd
> +  cmd = "${pkgs.ttyd}/bin/ttyd ${concatStringsSep " " args} ${pkgs.shadow}/bin/login";

Use `lib.escapeShellArgs` instead of `concatStringsSep " "`
