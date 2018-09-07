From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] watchexec: darwin support
Date: Fri, 07 Sep 2018 16:26:57 +0000
Message-ID: <46313.rc216015586@nixpkgs.nixlore.dev>
In-Reply-To: <46313.patch.b3a2391c538e@nixpkgs.nixlore.dev>
References: <46313@nixpkgs.nixlore.dev> <46313.patch.b3a2391c538e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46313#discussion_r216015586
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/watchexec/default.nix b/pkgs/tools/misc/watchexec/default.nix
> @@ -1,23 +1,30 @@
> [...]
>    name = "watchexec-${version}";
> -  version = "1.9.0";
> +  version = "1.8.6";
> +  buildInputs = stdenv.lib.optional stdenv.isDarwin [ CoreServices ];
> +
> +  preConfigure = ''
> +    export NIX_LDFLAGS="-F${CoreFoundation}/Library/Frameworks -framework CoreFoundation $NIX_LDFLAGS"
> +  '';

This should be made conditional on `stdenv.isDarwin`.
