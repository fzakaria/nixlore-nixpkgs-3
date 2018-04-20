From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sympow: init at 1.018.1
Date: Fri, 20 Apr 2018 00:43:00 +0000
Message-ID: <38804.rc182921535@nixpkgs.nixlore.dev>
In-Reply-To: <38804.rc182095316@nixpkgs.nixlore.dev>
References: <38804@nixpkgs.nixlore.dev> <38804.rc182095316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38804#discussion_r182921535
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/sympow/default.nix b/pkgs/development/libraries/science/math/sympow/default.nix
> @@ -0,0 +1,82 @@
> +{ stdenv
> +, fetchurl
> +, fetchpatch
> +, makeWrapper
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "sympow";

The standard way of doing this is not to define pname unless it's actively used for something.
