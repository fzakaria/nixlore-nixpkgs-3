From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] msmtp: compiles with keyring support by default
Date: Mon, 23 Oct 2017 19:35:56 +0000
Message-ID: <30584.rc146371125@nixpkgs.nixlore.dev>
In-Reply-To: <30584.rc146121853@nixpkgs.nixlore.dev>
References: <30584@nixpkgs.nixlore.dev> <30584.rc146121853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30584#discussion_r146371125
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
> @@ -1,5 +1,6 @@
>  { stdenv, lib, fetchurl, autoreconfHook, pkgconfig
>  , openssl, netcat-gnu, gnutls, gsasl, libidn, Security
> +, libsecret, withKeyring ? true

The difference I see is that those are already required dependencies, but as you are proposing `libsecret` as an optional dependency.

My way of doing it would be without the `withKeyring` parameter and use the `isNull` builtin for the configure flags (nothing would be needed for `buildInputs` IIRC).
