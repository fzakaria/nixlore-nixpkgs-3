From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: Cleanup of Nix
Date: Fri, 25 Aug 2017 16:18:57 +0000
Message-ID: <28556.rc135298148@nixpkgs.nixlore.dev>
In-Reply-To: <28556.patch.df7c305c4cba@nixpkgs.nixlore.dev>
References: <28556@nixpkgs.nixlore.dev> <28556.patch.df7c305c4cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28556#discussion_r135298148
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -314,12 +234,126 @@ stdenv.mkDerivation {
> [...]
> +    '' + (if targetPlatform.isDarwin then ''
> +        printf "export LD_DYLD_PATH=%q\n" "$dynamicLinker" >> $out/nix-support/setup-hook
> +    '' else ''
> +        if [ -e ${libc_lib}/lib/32/ld-linux.so.2 ]; then
> +          echo ${libc_lib}/lib/32/ld-linux.so.2 > $out/nix-support/dynamic-linker-m32
> +        fi
> +
> +        local ldflagsBefore=(-dynamic-linker "$dynamicLinker")

Added `local` to avoid it lasting to the next phase, and because it weirdly caused `substituteAll` problems if I didn't.
