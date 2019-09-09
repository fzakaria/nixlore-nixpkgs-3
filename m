From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: fix qt wrapper
Date: Mon, 09 Sep 2019 14:07:06 +0000
Message-ID: <68309.rc322261761@nixpkgs.nixlore.dev>
In-Reply-To: <68309.rc322014033@nixpkgs.nixlore.dev>
References: <68309@nixpkgs.nixlore.dev> <68309.rc322014033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68309#discussion_r322261761
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -30,6 +30,8 @@ in stdenv.mkDerivation rec {
>      sha256 = "0gi4a73szaa8iz5q1gxgpsnyvhhghcfqm6bfwwxbix4m5csbfgh9";
>    };
>  
> +  nativeBuildInputs = [ qt5.wrapQtAppsHook ];

Thanks for the link, didn't know that existed :)

I've changed the derivation according to those rules. Unfortunately the `wrapQtAppsHook` only wraps ELF files and `$out/bin/sonic-pi` is a shell script. So I still had to manually wrap the "binary" with in fixup.
