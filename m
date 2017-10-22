From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] msmtp: compiles with keyring support by default
Date: Sun, 22 Oct 2017 04:47:43 +0000
Message-ID: <30584.rc146121853@nixpkgs.nixlore.dev>
In-Reply-To: <30584.patch.842ce4055698@nixpkgs.nixlore.dev>
References: <30584@nixpkgs.nixlore.dev> <30584.patch.842ce4055698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30584#discussion_r146121853
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
> @@ -1,5 +1,6 @@
>  { stdenv, lib, fetchurl, autoreconfHook, pkgconfig
>  , openssl, netcat-gnu, gnutls, gsasl, libidn, Security
> +, libsecret, withKeyring ? true

I believe the canonical way to do this is:
```, withKeyring ? true, libsecret ? null```
