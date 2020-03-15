From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: fix building cross-compiler on 32-bit host platforms
Date: Sun, 15 Mar 2020 02:32:12 +0000
Message-ID: <82510.rc392635638@nixpkgs.nixlore.dev>
In-Reply-To: <82510.rc392497132@nixpkgs.nixlore.dev>
References: <82510@nixpkgs.nixlore.dev> <82510.rc392497132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82510#discussion_r392635638
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
> @@ -201,11 +201,11 @@ postConfigure() {
>  
>  
>  preInstall() {
> +    mkdir -p "$out/${targetConfig}/lib"

Multilib is disabled for normal builds. In all the 64-bit GCCs I have built, `lib64` is a symlink to `lib`. The only place I can find in nixpkgs where `enableMultilib` is true is `gcc_multi`.
