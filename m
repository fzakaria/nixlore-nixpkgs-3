From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] msmtp: compiles with keyring support by default
Date: Tue, 24 Oct 2017 07:17:25 +0000
Message-ID: <30584.rc146470678@nixpkgs.nixlore.dev>
In-Reply-To: <30584.rc146121853@nixpkgs.nixlore.dev>
References: <30584@nixpkgs.nixlore.dev> <30584.rc146121853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30584#discussion_r146470678
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
> @@ -1,5 +1,6 @@
>  { stdenv, lib, fetchurl, autoreconfHook, pkgconfig
>  , openssl, netcat-gnu, gnutls, gsasl, libidn, Security
> +, libsecret, withKeyring ? true

not sure I got your last sentence: so you would prefer with withKeyring ? and the libsecret ? null is just to hint at thepackage being optional ?
which maintainer should I listen to :D ?
I prefer the withKeyring approach (explicit over implicit)
