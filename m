From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Wed, 03 Jan 2018 23:09:50 +0000
Message-ID: <30882.rc159550436@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r159550436
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/w3m/default.nix b/pkgs/applications/networking/browsers/w3m/default.nix
> @@ -57,10 +57,15 @@ stdenv.mkDerivation rec {
>      [ "--with-ssl=${openssl.dev}" "--with-gc=${boehmgc.dev}" ]
>      ++ optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
>        "ac_cv_func_setpgrp_void=yes"
> +      "AR=${stdenv.cc.bintools.targetPrefix}arc"

typo: probably meant `ar` not `arc`
