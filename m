From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Sun, 05 Apr 2020 17:30:53 +0000
Message-ID: <83896.rc403732687@nixpkgs.nixlore.dev>
In-Reply-To: <83896.rc403730263@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.rc403730263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r403732687
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -204,8 +101,6 @@ let
>            --replace '@PHP_LDFLAGS@' ""
>        done
>  
> -      substituteInPlace ./build/libtool.m4 --replace /usr/bin/file ${file}/bin/file

Do you find anything that is broken due to removing this line other than this warning?

Having this line in adds `5.7M` to the closure size, and if that only is to get rid of a warning but actually not solve any issues, then we're not pulling file in.

Because 5.7M is 6% added closure size.
