From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm 5: split out compiler-rt and remove libcxxabi dep
Date: Thu, 14 Jun 2018 23:00:54 +0000
Message-ID: <42048.rc195596005@nixpkgs.nixlore.dev>
In-Reply-To: <42048.rc195576826@nixpkgs.nixlore.dev>
References: <42048@nixpkgs.nixlore.dev> <42048.rc195576826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42048#discussion_r195596005
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/default.nix b/pkgs/development/compilers/llvm/5/default.nix
> @@ -24,12 +23,19 @@ let
> [...]
> +    mkExtraBuildCommands = cc: ''
> +      rsrc="$out/resource-root"
> +      mkdir "$rsrc"
> +      ln -s "${cc}/lib/clang/${release_version}/include" "$rsrc"
> +      ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
> +      echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
> +    '' + stdenv.lib.optionalString stdenv.targetPlatform.isLinux ''
> +      echo "--gcc-toolchain=${tools.clang-unwrapped.gcc}" >> $out/nix-support/cc-cflags

Oh but there's some funky cc-wrapper, switch, and emscripten stuff about this too. Nasty all around, but this is big enough already.
