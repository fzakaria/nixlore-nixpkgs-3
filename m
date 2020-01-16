From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: init
Date: Thu, 16 Jan 2020 15:19:16 +0000
Message-ID: <77252.rc367477207@nixpkgs.nixlore.dev>
In-Reply-To: <77252.rc367148232@nixpkgs.nixlore.dev>
References: <77252@nixpkgs.nixlore.dev> <77252.rc367148232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77252#discussion_r367477207
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +    config = mkOption {
> +      example = ''
> +        [[interfaces]]
> +        name = "eth0"
> +        send_advertisements = true
> +      '';
> +      type = types.lines;

It's just changing the type to `types.path`, changing the example to my above comment, removing the `configFile = pkgs.writeText "corerad.toml" cfg.config;` at the top of the file, and using `cfg.configFile` instead in the `ExecStart`.

Another module doing this is e.g. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/security/shibboleth-sp.nix
