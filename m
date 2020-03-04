From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Wed, 04 Mar 2020 23:07:40 +0000
Message-ID: <58606.rc387988434@nixpkgs.nixlore.dev>
In-Reply-To: <58606.patch.44d32d510082@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev> <58606.patch.44d32d510082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#discussion_r387988434
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
> @@ -213,9 +213,24 @@ preInstall() {
> [...]
> +    if [[ -d "$out/$target_triple/lib" && -n "$(ls -A $out/$target_triple/lib)" ]]; then
> +        moveToOutput "$target_triple/lib/lib*.so*" "$lib"
> +        moveToOutput "$target_triple/lib/lib*.la" "$lib"
> +        moveToOutput "$target_triple/lib/lib*.dylib" "$lib"
> +        mv "$lib/$target_triple"/lib/* "$lib/lib/"
> +        rmdir -p --ignore-fail-on-non-empty "$lib/$target_triple/lib" || :
> +    elif [[ -d "$out/$target_triple/lib64" && -n "$(ls -A $out/$target_triple/lib64)" ]]; then
> +        moveToOutput "$target_triple/lib64/lib*.so*" "$lib"

I think you can remove the special handling of `lib64` if you replace `$out` with `$out/$targetConfig` in the `preInstall` hook above. This should cause the libraries to be installed into `lib` rather than `lib64`, and since `$targetConfig` is empty during native builds, it will work for both native and cross.
