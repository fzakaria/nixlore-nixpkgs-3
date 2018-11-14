From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] transcribe: 8.40 -> 8.72
Date: Wed, 14 Nov 2018 22:34:57 +0000
Message-ID: <50337.rc233647589@nixpkgs.nixlore.dev>
In-Reply-To: <50337.patch.3262551f98b3@nixpkgs.nixlore.dev>
References: <50337@nixpkgs.nixlore.dev> <50337.patch.3262551f98b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50337#discussion_r233647589
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/transcribe/default.nix b/pkgs/applications/audio/transcribe/default.nix
> @@ -1,33 +1,31 @@
> [...]
> +  buildInputs = with gst_all_1; [ gst-plugins-base gst-plugins-good
> +    gst-plugins-bad gst-plugins-ugly ];
>  
>    dontPatchELF = true;
>  
> -  libPath = lib.makeLibraryPath [
> -    stdenv.cc.cc glib gtk2 atk pango cairo gdk_pixbuf alsaLib
> +  libPath = with gst_all_1; lib.makeLibraryPath [

Can you make this `stdenv.lib.makeLibraryPath`?
