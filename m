From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add openconnect pa
Date: Sat, 17 Nov 2018 19:42:37 +0000
Message-ID: <50513.rc234418947@nixpkgs.nixlore.dev>
In-Reply-To: <50513.patch.88eb07017fde@nixpkgs.nixlore.dev>
References: <50513@nixpkgs.nixlore.dev> <50513.patch.88eb07017fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50513#discussion_r234418947
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect_pa/default.nix b/pkgs/tools/networking/openconnect_pa/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, vpnc, openssl ? null, gnutls ? null, gmp, libxml2, stoken, zlib, autoreconfHook } :
> +
> +assert (openssl != null) == (gnutls == null);
> +
> +let
> +  version = "7.08";

When I see this I'm assuming that this is going to be the `7.08` release of `openconnect_pa`.

However the `rev` used for the fetch is `"e5fe063a087385c5b157ad7a9a3fa874181f6e3b"` which isn't a release but a [commit ](https://github.com/dlenski/openconnect/commit/e5fe063a087385c5b157ad7a9a3fa874181f6e3b) from the repo.

So this should be in the format `unstable-YYYY-MM-DD`.

##### See also [`Packaging Naming`](https://nixos.org/nixpkgs/manual/#sec-package-naming) in the nixpkgs docs.
> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
