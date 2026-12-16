From: "imikado" <imikado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot_4_8: init at 4.8-stable
Date: Wed, 16 Dec 2026 07:56:54 +0000
Message-ID: <601314.rc4942472061@nixpkgs.nixlore.dev>
In-Reply-To: <601314.rc4913427116@nixpkgs.nixlore.dev>
References: <601314@nixpkgs.nixlore.dev> <601314.rc4913427116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601314#discussion_r4942472061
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

It's done, the dlopen libs are now only added for 4.8+. 
And ok for the follow-up PR switching godot_4 to 4.8 once this one will be merged
