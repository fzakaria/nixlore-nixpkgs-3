From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add a wrapper to gdb which adds gcc (or other paths) as safe path
Date: Mon, 05 Nov 2018 16:40:28 +0000
Message-ID: <11139.rc230822760@nixpkgs.nixlore.dev>
In-Reply-To: <11139.patch.b22fa3ffdc89@nixpkgs.nixlore.dev>
References: <11139@nixpkgs.nixlore.dev> <11139.patch.b22fa3ffdc89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11139#discussion_r230822760
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5897,13 +5897,15 @@ let
>      ruby = ruby_2_0_0;
>    };
>  
> -  gdb = callPackage ../development/tools/misc/gdb {
> +  gdbWithoutWrapper = callPackage ../development/tools/misc/gdb {

Commonly we use the `-unwrapped` suffix instead.
