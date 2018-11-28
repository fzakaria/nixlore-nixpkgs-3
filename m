From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Wed, 28 Nov 2018 21:56:35 +0000
Message-ID: <48803.rc237277124@nixpkgs.nixlore.dev>
In-Reply-To: <48803.patch.a3a6ad7a01e9@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev> <48803.patch.a3a6ad7a01e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#discussion_r237277124
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/custom/default.nix b/pkgs/stdenv/custom/default.nix
> @@ -2,7 +2,7 @@
>  , localSystem, crossSystem, config, overlays
>  }:
>  
> -assert crossSystem == null;
> +assert crossSystem == localSystem;

We're getting closer to changing these to `buildPlatform` and `hostPlatform` :). Good discovery!
