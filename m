From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: fix building cross-compiler on 32-bit host platforms
Date: Sun, 15 Mar 2020 04:21:42 +0000
Message-ID: <82510.rc392640124@nixpkgs.nixlore.dev>
In-Reply-To: <82510.rc392497132@nixpkgs.nixlore.dev>
References: <82510@nixpkgs.nixlore.dev> <82510.rc392497132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82510#discussion_r392640124
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
> @@ -201,11 +201,11 @@ postConfigure() {
>  
>  
>  preInstall() {
> +    mkdir -p "$out/${targetConfig}/lib"

Oh oops I forgot the `-z` and got it backwards.
