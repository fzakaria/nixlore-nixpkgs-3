From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update and introduce Godot and godot_headers
Date: Sun, 18 Mar 2018 15:59:16 +0000
Message-ID: <34971.rc175293701@nixpkgs.nixlore.dev>
In-Reply-To: <34971.rc175236226@nixpkgs.nixlore.dev>
References: <34971@nixpkgs.nixlore.dev> <34971.rc175236226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34971#discussion_r175293701
X-GitHub-Login: Twey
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

Yes, I believe so.  Tweaked.
