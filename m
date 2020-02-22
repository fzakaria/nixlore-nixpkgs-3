From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: fix build
Date: Sat, 22 Feb 2020 21:07:34 +0000
Message-ID: <80700.rc382941644@nixpkgs.nixlore.dev>
In-Reply-To: <80700.rc382878220@nixpkgs.nixlore.dev>
References: <80700@nixpkgs.nixlore.dev> <80700.rc382878220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80700#discussion_r382941644
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
> @@ -194,6 +194,13 @@ in stdenv.mkDerivation {
>        autoconf automake libtool # still needed for some components. Check if that is the case with 19.0
>      ] ++ lib.optionals useWayland [ wayland-protocols ];
>  
> +    patches = [
> +      (fetchpatch {

Used your comment, thanks, @cole-h :).
