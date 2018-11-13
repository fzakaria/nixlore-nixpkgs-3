From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect-globalprotect: init at 7.08
Date: Tue, 13 Nov 2018 10:55:02 +0000
Message-ID: <49927.rc232988196@nixpkgs.nixlore.dev>
In-Reply-To: <49927.patch.ef09c3d400f7@nixpkgs.nixlore.dev>
References: <49927@nixpkgs.nixlore.dev> <49927.patch.ef09c3d400f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49927#discussion_r232988196
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect-globalprotect/default.nix b/pkgs/tools/networking/openconnect-globalprotect/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, autoconf, automake, pkgconfig, libtool, vpnc, openssl ? null, gnutls ? null, gmp, libxml2, stoken, zlib } :
> +
> +assert (openssl != null) == (gnutls == null);
> +
> +stdenv.mkDerivation rec {
> +  name = "openconnect-globalprotect-7.08";
> +
> +  src = fetchGit {

Please use `fetchFromGitHub` here :)
