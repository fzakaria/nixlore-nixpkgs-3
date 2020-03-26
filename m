From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixiecore: init
Date: Thu, 26 Mar 2020 04:02:34 +0000
Message-ID: <83406.rc398305389@nixpkgs.nixlore.dev>
In-Reply-To: <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
References: <83406@nixpkgs.nixlore.dev> <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83406#discussion_r398305389
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,112 @@
> [...]
> +        default = 80;
> +        description = "HTTP port for status information (can be the same as --port)";
> +      };
> +
> +      apiServer = mkOption {
> +        type = types.str;
> +        example = "127.0.0.1:8080";
> +        description = "IPv4 address with port of the API. Ignored unless mode is set to 'api'";

This can be a host:port too, it's "whatever Go accepts when dialing an HTTP server".
