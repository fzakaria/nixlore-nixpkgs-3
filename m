From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_gnupg: init at 0.1
Date: Tue, 25 Aug 2020 23:14:46 +0000
Message-ID: <78143.rc476841602@nixpkgs.nixlore.dev>
In-Reply-To: <78143.patch.d9d3013117db@nixpkgs.nixlore.dev>
References: <78143@nixpkgs.nixlore.dev> <78143.patch.d9d3013117db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78143#discussion_r476841602
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_gnupg/default.nix b/pkgs/os-specific/linux/pam_gnupg/default.nix
> @@ -0,0 +1,31 @@
> +{stdenv, fetchFromGitHub, autoreconfHook, libtool, pam, gnupg }:
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +  pname = "pam_gnupg";

~~Not sure why an underscore is used here, upstream has `pam-gnupg`?~~

Nevermind, it's following the existing pattern.
