From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigrok suite: enable for darwin
Date: Thu, 06 Jun 2019 21:11:50 +0000
Message-ID: <62782.rc291373717@nixpkgs.nixlore.dev>
In-Reply-To: <62782.rc291353052@nixpkgs.nixlore.dev>
References: <62782@nixpkgs.nixlore.dev> <62782.rc291353052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62782#discussion_r291373717
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librevisa/default.nix b/pkgs/development/libraries/librevisa/default.nix
> @@ -24,7 +24,6 @@ stdenv.mkDerivation rec {
>      '';
>      homepage = http://www.librevisa.org/;
>      license = licenses.gpl3Plus;
> -    platforms = platforms.linux;

That's a valid concern. But at least hydra will default to "x86_64-linux" if no platforms is specified:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release-lib.nix#L148

I think ```platforms.all``` makes the most sense here.
