From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwallet: support GPG-encrypted wallets
Date: Thu, 30 Mar 2017 23:10:51 +0000
Message-ID: <23622.rc109059069@nixpkgs.nixlore.dev>
In-Reply-To: <23622@nixpkgs.nixlore.dev>
References: <23622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23622#discussion_r109059069
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -30,9 +32,6 @@ stdenv.mkDerivation rec {
>    NIX_CFLAGS_COMPILE =
>      with stdenv; lib.optional (system == "i686-linux") "-D_FILE_OFFSET_BITS=64";
>  
> -  AM_CXXFLAGS =
> -    with stdenv; lib.optional (isDarwin) "-D_POSIX_C_SOURCE=200809L";
> -

BTW: Why did you drop this? Should I include that change for 1.9.0? I'm actually a bit confused because this is for macOS/Darwin only and according to you PR you didn't build this on macOS - are you sure that works?

**Edit**: nvm, found it: https://bugs.gnupg.org/gnupg/issue2910
