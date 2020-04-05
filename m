From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Sun, 05 Apr 2020 17:11:04 +0000
Message-ID: <83896.rc403730263@nixpkgs.nixlore.dev>
In-Reply-To: <83896.patch.ca8b8a26e9b2@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.patch.ca8b8a26e9b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r403730263
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -204,8 +101,6 @@ let
>            --replace '@PHP_LDFLAGS@' ""
>        done
>  
> -      substituteInPlace ./build/libtool.m4 --replace /usr/bin/file ${file}/bin/file

This replace don't need?
Error - `./configure: line 84378: /usr/bin/file: No such file or directory`
