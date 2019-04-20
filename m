From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Sat, 20 Apr 2019 00:46:32 +0000
Message-ID: <58606.rc277117616@nixpkgs.nixlore.dev>
In-Reply-To: <58606.patch.44d32d510082@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev> <58606.patch.44d32d510082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#discussion_r277117616
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
> @@ -213,9 +213,24 @@ preInstall() {
>  
>  postInstall() {
>      # Move runtime libraries to $lib.
> -    moveToOutput "lib/lib*.so*" "$lib"
> -    moveToOutput "lib/lib*.la"  "$lib"
> -    moveToOutput "lib/lib*.dylib" "$lib"
> +    if [[ -d "$out/$target_triple/lib" && -n "$(ls -A $out/$target_triple/lib)" ]]; then

i should check if `$target_triple` is defined first
