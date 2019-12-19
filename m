From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix web login
Date: Thu, 19 Dec 2019 20:27:28 +0000
Message-ID: <76056.rc360096298@nixpkgs.nixlore.dev>
In-Reply-To: <76056.rc360093212@nixpkgs.nixlore.dev>
References: <76056@nixpkgs.nixlore.dev> <76056.rc360093212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76056#discussion_r360096298
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -95,9 +95,28 @@ in mkDerivation {
>          cp $icon $out/share/icons/hicolor/$path/apps/us.zoom.Zoom.png
>      done
>  
> -    ln -s $out/share/zoom-us/zoom $out/bin/zoom-us
> +
> +    # Do the manual Qt wrapping, because existing hook doesn't support our usecase
> +    qtWrapperArgs+=(--prefix XDG_DATA_DIRS : "$out/share/zoom-us")

After inspecting the produced wrappers they're missing an entry to XDG_DATA_DIRS for `$out/share` which **needs** to be in these wrappers too. I see code in wrapQtAppsHook for that, so this confuses me.

Can you also add a comment why we need the `zoom-us` subdir in XDG_DATA_DIRS?
