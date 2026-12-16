From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot_4_8: init at 4.8-stable
Date: Wed, 16 Dec 2026 00:05:34 +0000
Message-ID: <601314.rc4938794377@nixpkgs.nixlore.dev>
In-Reply-To: <601314.rc4913427116@nixpkgs.nixlore.dev>
References: <601314@nixpkgs.nixlore.dev> <601314.rc4913427116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601314#discussion_r4938794377
X-GitHub-Login: corngood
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

After looking in to this I think that leaving export-templates-bin unpatched is the right thing to do.  People may expect to use those templates to target other Linux systems.  Additionally it would be weird to patch only the template for the current platform and leave the rest unpatched.

@imikado could you just make this conditional on 4.8+?
