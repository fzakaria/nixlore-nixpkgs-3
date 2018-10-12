From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: 2.0.15 -> 2.0.17, add NixOS module
Date: Fri, 12 Oct 2018 22:24:45 +0000
Message-ID: <48289.rc224929841@nixpkgs.nixlore.dev>
In-Reply-To: <48289.rc224925186@nixpkgs.nixlore.dev>
References: <48289@nixpkgs.nixlore.dev> <48289.rc224925186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48289#discussion_r224929841
X-GitHub-Login: lukateras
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

I know about `remarshal`, but concerned about build time and closure size. One of my targets for this service is a 1GHz single-core `armv7l`.

If I add more conversion types to that tool, will it perhaps be more appropriate?
