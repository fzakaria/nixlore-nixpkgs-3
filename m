From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metabase: service module and test
Date: Sat, 10 Aug 2019 01:54:56 +0000
Message-ID: <66399.rc312685982@nixpkgs.nixlore.dev>
In-Reply-To: <66399.patch.69089e990ef5@nixpkgs.nixlore.dev>
References: <66399@nixpkgs.nixlore.dev> <66399.patch.69089e990ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66399#discussion_r312685982
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/metabase.nix b/nixos/modules/services/misc/metabase.nix
> @@ -0,0 +1,103 @@
> [...]
> +      } // optionalAttrs (cfg.ssl.enable) {
> +        MB_JETTY_SSL = true;
> +        MB_JETTY_SSL_PORT = toString cfg.ssl.port;
> +        MB_JETTY_SSL_KEYSTORE = cfg.ssl.keystore;
> +      };
> +      serviceConfig = {
> +        DynamicUser = true;
> +        StateDirectory = baseNameOf dataDir;

Using more than one `StateDirectory` with `DynamicUser` might be problematic? Due to a bug? In `systemd`?

Not relevant for this PR as running `metabase` seems to create the `plugins` directory anyways. :man_shrugging:
