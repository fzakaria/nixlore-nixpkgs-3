From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpDris2: add mutagen for cover art support
Date: Fri, 11 Aug 2017 22:46:36 +0000
Message-ID: <28063.rc132797186@nixpkgs.nixlore.dev>
In-Reply-To: <28063.rc132796754@nixpkgs.nixlore.dev>
References: <28063@nixpkgs.nixlore.dev> <28063.rc132796754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28063#discussion_r132797186
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mpdris2/default.nix b/pkgs/tools/audio/mpdris2/default.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    buildInputs = [ intltool autoreconfHook pythonPackages.wrapPython ];
> -  propagatedBuildInputs = with pythonPackages; [ python pygtk dbus-python ];
> +  propagatedBuildInputs = with pythonPackages; [ python pygtk dbus-python mutagen ];

`propagatedBuildInputs` will propagate all elements of this list to other derivations, using this derivation in `buildInputs`
