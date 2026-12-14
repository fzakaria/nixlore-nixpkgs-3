From: "imikado" <imikado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot_4_8: init at 4.8-stable
Date: Mon, 14 Dec 2026 20:27:14 +0000
Message-ID: <601314.rc4919726896@nixpkgs.nixlore.dev>
In-Reply-To: <601314.rc4913427116@nixpkgs.nixlore.dev>
References: <601314@nixpkgs.nixlore.dev> <601314.rc4913427116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601314#discussion_r4919726896
X-GitHub-Login: imikado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
> @@ -325,6 +337,14 @@ let
>                      nativeBuildInputs =
>                        prev.nativeBuildInputs or [ ] ++ lib.optional stdenv.hostPlatform.isElf autoPatchelfHook;
>  
> +                    # libraries listed in the templates' .note.dlopen section
> +                    buildInputs =
> +                      prev.buildInputs or [ ]
> +                      ++ lib.optionals stdenv.hostPlatform.isLinux [

i got this output:
`
searching for dependencies of .../godot-export-templates-bin-4.8-stable-export/bin/test
    libdbus-1.so.3 -> not found!
    any(libudev.so.1, libudev.so.1, libudev.so.0) -> not found!
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libdbus-1.so.3 wanted by .../bin/test
error: auto-patchelf could not satisfy dependency any(libudev.so.1, libudev.so.1, libudev.so.0) wanted by .../bin/test`
