From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qgpgme: fix tests after 2019-01-06
Date: Tue, 22 Jan 2019 19:09:49 +0000
Message-ID: <53693.rc249920732@nixpkgs.nixlore.dev>
In-Reply-To: <53693.patch.96bfa255001f@nixpkgs.nixlore.dev>
References: <53693@nixpkgs.nixlore.dev> <53693.patch.96bfa255001f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53693#discussion_r249920732
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -31,6 +31,14 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ file pkgconfig gnupg autoreconfHook git texinfo ]
>    ++ lib.optionals pythonSupport [ python swig2 which ncurses ];
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-key-expiry.patch";
> +      url = "https://files.gnupg.net/file/data/fehgbjmataj5tc2pnfhj/PHID-FILE-aqck6l4elhw53tjanrie/file";

Hmm, I think this might be stable: https://dev.gnupg.org/rM66376f3e206a1aa791d712fb8577bb3490268f60?diff=1
