From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] misc pkgs: Clean up cross
Date: Wed, 06 Sep 2017 03:19:37 +0000
Message-ID: <29028.rc137163270@nixpkgs.nixlore.dev>
In-Reply-To: <29028.rc137151711@nixpkgs.nixlore.dev>
References: <29028@nixpkgs.nixlore.dev> <29028.rc137151711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29028#discussion_r137163270
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/zile/default.nix b/pkgs/applications/editors/zile/default.nix
> @@ -11,9 +11,6 @@ stdenv.mkDerivation rec {
>    buildInputs = [ pkgconfig ncurses boehmgc ];
>    nativeBuildInputs = [ help2man perl ];
>  
> -  # `help2man' wants to run Zile, which fails when cross-compiling.
> -  crossAttrs.nativeBuildInputs = [];

I'm sorry @dezgeg. Indeed I had seen that same thing with coreutils. I forgot and thought the comment meant native `help2man` failed to build, which isn't true (and I checked that) but perhaps could have been when the `nativeDrv`s were weird.

I'll revert this part of it.
