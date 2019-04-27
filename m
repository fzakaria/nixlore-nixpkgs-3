From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documize-module: refactor and add more options
Date: Sat, 27 Apr 2019 22:06:17 +0000
Message-ID: <60309.rc279169877@nixpkgs.nixlore.dev>
In-Reply-To: <60309.patch.5fb48557f571@nixpkgs.nixlore.dev>
References: <60309@nixpkgs.nixlore.dev> <60309.patch.5fb48557f571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60309#discussion_r279169877
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/documize.nix b/nixos/modules/services/web-apps/documize.nix
> @@ -3,65 +3,119 @@
> [...]
> -        type = types.port;
> -        example = 3000;
> -        description = ''
> -          Which TCP port to serve.
> -        '';
> -      };
> +    port = mkOption {
> +      type = types.int;

`types.port` fits better here.
