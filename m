From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Tue, 29 Oct 2019 22:59:55 +0000
Message-ID: <68604.rc340365403@nixpkgs.nixlore.dev>
In-Reply-To: <68604.patch.6b3cc03b4550@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.patch.6b3cc03b4550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r340365403
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -0,0 +1,184 @@
> [...]
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    warnings = optional (cfg.password != null) "ttyd passwords will be stored as plaintext in the Nix store!";
> +
> +    assertions =
> +      [ { assertion = cfg.enableSSL == true

`cfg.enableSSL == true` is the same as just `cfg.enableSSL` :)
