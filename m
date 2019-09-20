From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Fri, 20 Sep 2019 20:26:29 +0000
Message-ID: <68604.rc326790585@nixpkgs.nixlore.dev>
In-Reply-To: <68604.patch.6b3cc03b4550@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.patch.6b3cc03b4550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r326790585
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -0,0 +1,202 @@
> [...]
> +      [ { assertion = cfg.enableSSL == true
> +            -> cfg.certFile != null && cfg.keyFile != null && cfg.caFile != null;
> +          message = "SSL is enabled for ttyd, but no certFile, keyFile or caFile has been specefied."; }
> +        { assertion = ! (cfg.interface != null && cfg.socket != null);
> +          message = "Cannot set both interface and socket for ttyd."; }
> +        { assertion = (cfg.username != null -> cfg.password != null) &&
> +                      (cfg.password != null -> cfg.username != null);
> +          message = "Need to set both username and password"; }

Needs to mention that this is about `ttyd`
