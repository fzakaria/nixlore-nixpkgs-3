From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot_4_8: init at 4.8-stable
Date: Mon, 14 Dec 2026 13:07:11 +0000
Message-ID: <601314.rc4913427116@nixpkgs.nixlore.dev>
In-Reply-To: <601314.patch.7f22e596d28f@nixpkgs.nixlore.dev>
References: <601314@nixpkgs.nixlore.dev> <601314.patch.7f22e596d28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601314#discussion_r4913427116
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214130711.kLSzvPRADxT4q_kstPJ6o4WGot4F0s45PJJNc3vwCYo@z>

> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
> @@ -325,6 +337,14 @@ let
>                      nativeBuildInputs =
>                        prev.nativeBuildInputs or [ ] ++ lib.optional stdenv.hostPlatform.isElf autoPatchelfHook;
>  
> +                    # libraries listed in the templates' .note.dlopen section
> +                    buildInputs =
> +                      prev.buildInputs or [ ]
> +                      ++ lib.optionals stdenv.hostPlatform.isLinux [

What error do you get without this?

Edit: I'm wondering because it sounds like export-templates-bin needs to be patched (--add-needed?)
