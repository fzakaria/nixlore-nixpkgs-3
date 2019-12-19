From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix web login
Date: Thu, 19 Dec 2019 22:29:06 +0000
Message-ID: <76056.rc360150719@nixpkgs.nixlore.dev>
In-Reply-To: <76056.rc360093212@nixpkgs.nixlore.dev>
References: <76056@nixpkgs.nixlore.dev> <76056.rc360093212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76056#discussion_r360150719
X-GitHub-Login: danbst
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

@worldofpeace 
> I also believe you're wrapping in the wrong phase, can this be done in preFixup?

changed to `postFixup`, as I see there are some hooks added in `preFixup` in wrap-qt-setup-hook.sh. I don't know what will be the run order, but postFixup will definitely run after.
