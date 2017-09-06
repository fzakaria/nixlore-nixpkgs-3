From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] misc pkgs: Clean up cross
Date: Wed, 06 Sep 2017 01:12:37 +0000
Message-ID: <29028.rc137151711@nixpkgs.nixlore.dev>
In-Reply-To: <29028.patch.0825f30fd2b7@nixpkgs.nixlore.dev>
References: <29028@nixpkgs.nixlore.dev> <29028.patch.0825f30fd2b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29028#discussion_r137151711
X-GitHub-Login: dezgeg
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

Did you actually test that? IIRC coreutils suffers from the same problem, that to build a manpage for `foo`, it needs to execute `foo --help` piped to `help2man` which isn't obviously going to work when cross-compiling (and omitting help2man "helps" in the way that manpages aren't built and installed at all).
