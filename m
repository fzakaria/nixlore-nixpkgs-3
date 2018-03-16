From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update and introduce Godot and godot_headers
Date: Fri, 16 Mar 2018 23:30:58 +0000
Message-ID: <34971.rc175236226@nixpkgs.nixlore.dev>
In-Reply-To: <34971.patch.9508150198c2@nixpkgs.nixlore.dev>
References: <34971@nixpkgs.nixlore.dev> <34971.patch.9508150198c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34971#discussion_r175236226
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,41 +1,54 @@
> [...]
> +          (lib.mapAttrsToList (k: v: "${k}=${builtins.toJSON v}") options)}
>    '';
>  
>    installPhase = ''
> -    mkdir $out/bin -p
> -    cp bin/godot.* $out/bin/
> +    mkdir -p $out/bin
> +    cp -r bin/godot.x11.tools.64 $out/bin/godot

Just guessing, but on i686, doesn't the `.64` turn into a `.32`? I'm just guessing the reason of the previous `godot.*`, but maybe…?
