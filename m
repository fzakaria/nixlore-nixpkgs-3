From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: get rid of libkrb5 in the darwin closure
Date: Thu, 20 Dec 2018 20:39:07 +0000
Message-ID: <52591.rc243410210@nixpkgs.nixlore.dev>
In-Reply-To: <52591.patch.9a8861a5cf6d@nixpkgs.nixlore.dev>
References: <52591@nixpkgs.nixlore.dev> <52591.patch.9a8861a5cf6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52591#discussion_r243410210
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -5,8 +5,8 @@
>  , zlibSupport ? true, zlib ? null
>  , sslSupport ? zlibSupport, openssl ? null
>  , gnutlsSupport ? false, gnutls ? null
> -, scpSupport ? zlibSupport && !stdenv.isSunOS && !stdenv.isCygwin, libssh2 ? null
> -, gssSupport ? !stdenv.hostPlatform.isWindows, libkrb5 ? null
> +, scpSupport ? false, libssh2 ? null
> +, gssSupport ? false, libkrb5 ? null

I can change this to `!stdenv.isDarwin` if this is too controversial, but I personally don't think those should be enabled by default given that curlFull exists.
