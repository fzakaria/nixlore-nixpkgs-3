From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: 2.0.15 -> 2.0.17, add NixOS module
Date: Fri, 12 Oct 2018 22:49:35 +0000
Message-ID: <48289.rc224933127@nixpkgs.nixlore.dev>
In-Reply-To: <48289.rc224925186@nixpkgs.nixlore.dev>
References: <48289@nixpkgs.nixlore.dev> <48289.rc224925186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48289#discussion_r224933127
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +let
> +  cfg = config.services.dnscrypt-proxy2;
> +
> +  json = pkgs.writeText "dnscrypt-proxy.json" (builtins.toJSON cfg.config);
> +
> +  toml = pkgs.runCommand "dnscrypt-proxy.toml" {} ''
> +    ${pkgs.json-to-toml}/bin/json-to-toml < ${json} > $out

It would be nice if the output is pretty-printed with indentation to make it more readable.
