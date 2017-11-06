From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Mon, 06 Nov 2017 18:48:39 +0000
Message-ID: <30882.rc149167553@nixpkgs.nixlore.dev>
In-Reply-To: <30882.rc149075746@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev> <30882.rc149075746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r149167553
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -140,62 +139,74 @@ stdenv.mkDerivation {
> [...]
> +        ''
> +
> +        + optionalString cc.langVhdl or false ''
> +          ln -s $ccPath/''${prefix}ghdl $out/bin/''${prefix}ghdl
> +        ''
> +
> +        + ''
> +      done

Yes, I think so.
