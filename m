From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-client: add optional Shibboleth support
Date: Tue, 05 Sep 2017 17:32:59 +0000
Message-ID: <29025.rc137062788@nixpkgs.nixlore.dev>
In-Reply-To: <29025.rc137062239@nixpkgs.nixlore.dev>
References: <29025@nixpkgs.nixlore.dev> <29025.rc137062239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29025#discussion_r137062788
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
> @@ -1,5 +1,8 @@
>  { stdenv, fetchurl, writeScript, pkgconfig, cmake, qtbase, qttools
> -, seafile-shared, ccnet, makeWrapper }:
> +, seafile-shared, ccnet, makeWrapper
> +, withShibboleth ? false, qtwebengine }:

Well I think I'll use `true`then but I'll keep the option since it's also available upstream.
