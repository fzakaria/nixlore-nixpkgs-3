From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Clean up platform conditionals
Date: Mon, 26 Feb 2018 15:57:35 +0000
Message-ID: <35450.rc170639143@nixpkgs.nixlore.dev>
In-Reply-To: <35450.rc170414734@nixpkgs.nixlore.dev>
References: <35450@nixpkgs.nixlore.dev> <35450.rc170414734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35450#discussion_r170639143
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/bootstrap.nix b/pkgs/development/compilers/openjdk/bootstrap.nix
> @@ -40,13 +41,13 @@ let
> [...]
> +      patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux*.so.2 $i || true
> +      patchelf --set-rpath "${stdenv.cc.libc}/lib:$LIBDIRS" $i || true
>      done
>  
>      find $out -name \*.so\* | while read lib; do
> -      patchelf --set-interpreter ${glibc.out}/lib/ld-linux*.so.2 $lib || true
> -      patchelf --set-rpath "${glibc.out}/lib:${stdenv.cc.cc.lib}/lib:$LIBDIRS" $lib || true
> +      patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux*.so.2 $lib || true

Thanks for the info you two!

Yeah my thoughts are even if it doesn't work, its better to require `stdenv.cc.libc` to be `glibc` (which could be achieved with a one-off override, rather than whole-world stdenv switch) than hack it in like that.
