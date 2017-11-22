From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Wed, 22 Nov 2017 19:00:15 +0000
Message-ID: <30429.rc152653134@nixpkgs.nixlore.dev>
In-Reply-To: <30429.rc145396248@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev> <30429.rc145396248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#discussion_r152653134
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -4,7 +4,12 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  name = "gpgme-1.9.0";
> +  name = "gpgme-${version}";
> +  version = "1.9.0";
> +
> +  passthru = {
> +    pythonSourceRoot = "lang/python";

Can the Python bindings be build without building gpgme? If so, then a separate derivation. If not, then an output is typically preferred to reduce building time. It is not required however. I'd say leave it as it is.

Anyway, please remove `pythonSourceRoot`.
