From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Fri, 01 Mar 2019 03:34:04 +0000
Message-ID: <56555.rc261470114@nixpkgs.nixlore.dev>
In-Reply-To: <56555.patch.6948ffd39808@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.patch.6948ffd39808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r261470114
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -295,6 +295,11 @@ stdenv.mkDerivation {
>        hardening_unsupported_flags+=" stackprotector fortify pie pic"
>      ''
>  
> +    + optionalString targetPlatform.isWasm ''
> +      echo "--allow-undefined --no-entry" >> $out/nix-support/cc-ldflags

I don't think you want this. You can define a "foo.imports" file next to your library files that the linker will read for allowed undefined symbols (which should specifically just be the syscall symbols and users' symbols; EDIT: as in symbols that users intentionally left undefined).

I don't know why you'd have --no-entry
