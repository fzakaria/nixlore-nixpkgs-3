From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mingw_w64 fix to get cross-compilation working again
Date: Fri, 29 Dec 2017 19:20:24 +0000
Message-ID: <33167.rc159095077@nixpkgs.nixlore.dev>
In-Reply-To: <33167.rc159084172@nixpkgs.nixlore.dev>
References: <33167@nixpkgs.nixlore.dev> <33167.rc159084172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33167#discussion_r159095077
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/6/default.nix b/pkgs/development/compilers/gcc/6/default.nix
> @@ -155,13 +155,13 @@ let version = "6.4.0";
> [...]
>            "--enable-hash-synchronization"
> -          "--disable-libssp"
> +          "--enable-libssp"
>            "--disable-nls"
>            "--with-dwarf2"
>            # I think noone uses shared gcc libs in mingw, so we better do the same.
>            # In any case, mingw32 g++ linking is broken by default with shared libs,
>            # unless adding "-lsupc++" to any linking command. I don't know why.

@DavidEGrayson or we didn't build any C++ lol.
