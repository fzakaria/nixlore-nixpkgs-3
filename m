From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Wed, 07 Oct 2020 23:21:17 +0000
Message-ID: <83474.rc501364266@nixpkgs.nixlore.dev>
In-Reply-To: <83474.patch.97fe33e99607@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev> <83474.patch.97fe33e99607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#discussion_r501364266
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/acme-dns.nix b/nixos/modules/services/security/acme-dns.nix
> @@ -0,0 +1,471 @@
> [...]
> +    };
> +
> +    api = lib.mkOption {
> +      description = "HTTP API configuration.";
> +      default = {};
> +      type = types.submodule {
> +        options = {
> +          ip = lib.mkOption {

This should be called `listen` or `listenAddress` instead.
