From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olm: Allow building on Darwin
Date: Sun, 30 Jun 2019 18:18:37 +0000
Message-ID: <63958.rc298844184@nixpkgs.nixlore.dev>
In-Reply-To: <63958.patch.33c5f3cec745@nixpkgs.nixlore.dev>
References: <63958@nixpkgs.nixlore.dev> <63958.patch.33c5f3cec745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63958#discussion_r298844184
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/olm/default.nix b/pkgs/development/libraries/olm/default.nix
> @@ -22,5 +22,8 @@ stdenv.mkDerivation rec {
>    # requires optimisation but memory operations are compiled with -O0
>    hardeningDisable = ["fortify"];
>  
> +  buildFlags = if stdenv.cc.isClang then [ "CC=clang" ] else null;

makeFlags are used for build, check, and install. Using that is preferred.

Also, I think ```[ "CC=cc" ]``` will work as well
