From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] msmtp: compiles with keyring support by default
Date: Tue, 24 Oct 2017 07:26:05 +0000
Message-ID: <30584.rc146472178@nixpkgs.nixlore.dev>
In-Reply-To: <30584.rc146121853@nixpkgs.nixlore.dev>
References: <30584@nixpkgs.nixlore.dev> <30584.rc146121853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30584#discussion_r146472178
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
> @@ -1,5 +1,6 @@
>  { stdenv, lib, fetchurl, autoreconfHook, pkgconfig
>  , openssl, netcat-gnu, gnutls, gsasl, libidn, Security
> +, libsecret, withKeyring ? true

> you would prefer with withKeyring ? and the libsecret ?

```, withKeyring ? true, libsecret ? null```

and then:
```
  buildInputs = [ openssl gnutls gsasl libidn ]
    ++ stdenv.lib.optional withKeyring     libsecret
    ++ stdenv.lib.optional stdenv.isDarwin Security;
```

> which maintainer should I listen to :D ?

Me of course! Why would you even ask that?!?! 😃
