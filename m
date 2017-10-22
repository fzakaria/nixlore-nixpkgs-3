From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] msmtp: compiles with keyring support by default
Date: Sun, 22 Oct 2017 05:25:35 +0000
Message-ID: <30584.rc146122258@nixpkgs.nixlore.dev>
In-Reply-To: <30584.rc146121853@nixpkgs.nixlore.dev>
References: <30584@nixpkgs.nixlore.dev> <30584.rc146121853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30584#discussion_r146122258
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
> @@ -1,5 +1,6 @@
>  { stdenv, lib, fetchurl, autoreconfHook, pkgconfig
>  , openssl, netcat-gnu, gnutls, gsasl, libidn, Security
> +, libsecret, withKeyring ? true

why do it only for libsecret ? I don't see `libidn ? null, gnutls ? null`
