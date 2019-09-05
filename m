From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litmus: init at 0.13
Date: Thu, 05 Sep 2019 08:20:38 +0000
Message-ID: <68118.rc321131159@nixpkgs.nixlore.dev>
In-Reply-To: <68118.rc320933025@nixpkgs.nixlore.dev>
References: <68118@nixpkgs.nixlore.dev> <68118.rc320933025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68118#discussion_r321131159
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/litmus/default.nix b/pkgs/tools/networking/litmus/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl, openssl }:
> +
> +stdenv.mkDerivation rec {
> +  version = "0.13";
> +  name = "litmus-${version}";

Thanks. But when I understand RFC0035 correctly, it only says that ``name`` should be automatically set to ``${pname}-${version}``, if ``pname`` and ``version`` are set, to reduce redundancy. (But it seems that noone notices the downside of this -- it makes package-definitons less obvious, since then ``name`` is "magically" defined and comes out of nowhere. Explicit is better than implicit.)
But RFC0035 does neither require nor recommend to use ``pname``, so the above is perfectly fine.

If "you should use pname instead of name" is the official NixOS-optionion, it should be mentioned in the documentation.
