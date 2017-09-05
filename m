From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-client: add optional Shibboleth support
Date: Tue, 05 Sep 2017 17:30:37 +0000
Message-ID: <29025.rc137062239@nixpkgs.nixlore.dev>
In-Reply-To: <29025.patch.7cceee29fb71@nixpkgs.nixlore.dev>
References: <29025@nixpkgs.nixlore.dev> <29025.patch.7cceee29fb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29025#discussion_r137062239
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
> @@ -1,5 +1,8 @@
>  { stdenv, fetchurl, writeScript, pkgconfig, cmake, qtbase, qttools
> -, seafile-shared, ccnet, makeWrapper }:
> +, seafile-shared, ccnet, makeWrapper
> +, withShibboleth ? false, qtwebengine }:

You can default to `true`, if this feature does not introduce a regression or remove the feature flag completely.
