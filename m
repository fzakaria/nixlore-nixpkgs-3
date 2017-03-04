From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tome4: 1.4.6 -> 1.4.9
Date: Sat, 04 Mar 2017 17:21:50 +0000
Message-ID: <23488.rc104292564@nixpkgs.nixlore.dev>
In-Reply-To: <23488.patch.9a7043363ca3@nixpkgs.nixlore.dev>
References: <23488@nixpkgs.nixlore.dev> <23488.patch.9a7043363ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23488#discussion_r104292564
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tome4/default.nix b/pkgs/games/tome4/default.nix
> @@ -1,21 +1,22 @@
> [...]
> -    sed -e "s@/opt/SDL-2.0/include/SDL2@${SDL2}/include/SDL2@g" -e "s@/usr/include/GL@/run/opengl-driver/include@g" -i premake4.lua
> +    sed -e "s@/opt/SDL-2.0/include/SDL2@${SDL2.dev}/include/SDL2@g" -e "s@/usr/include/GL@/run/opengl-driver/include@g" -i premake4.lua
>      premake4 gmake
>    '';
>    makeFlags = [ "config=release" ];
>    installPhase = ''
>      install -Dm755 t-engine $out/opt/tome4/t-engine
> +    echo "#!/{bash}/bin/sh" >> tome4

You can also do `${stdenv.shell}` here, or simply use `/bin/sh` and rely on shebang patching to fixup the path.
