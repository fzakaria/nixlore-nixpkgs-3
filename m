From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: add service
Date: Wed, 25 Mar 2020 23:15:14 +0000
Message-ID: <83287.rc398227236@nixpkgs.nixlore.dev>
In-Reply-To: <83287.rc397464399@nixpkgs.nixlore.dev>
References: <83287@nixpkgs.nixlore.dev> <83287.rc397464399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83287#discussion_r398227236
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
> @@ -0,0 +1,208 @@
> [...]
> +      type = types.str;
> +      default = "/run/rtorrent/rpc.sock";
> +      description = ''
> +        RPC socket path.
> +      '';
> +    };
> +
> +    extraConfig = mkOption {

Looking at the example in https://rtorrent-docs.readthedocs.io/en/latest/cookbook.html#modernized-configuration-template, it pretty much looks to be an imperative programming language. I think an option `configText` of type `types.lines` would make sense, with the default configuration being defined as 
```
  config.services.rtorrent.configText = mkBefore ''
    # Instance layout (base paths)
    method.insert = cfg.basedir, private|const|string, (cat,"${cfg.dataDir}/")
    # ...
  '';
```

such that:
- If the user assigns to the option, it will come after the default config
- The user can override the whole config with a `mkForce` if necessary (so no hardcoded strings)

An additional `configFile` option could also be added, but other than users being able to set this to an impure path (which isn't really NixOS-y), I don't see much benefit in it, so I personally wouldn't do it if the `configText` idea works out.
