From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: fix build
Date: Sat, 22 Feb 2020 05:19:44 +0000
Message-ID: <80700.rc382887729@nixpkgs.nixlore.dev>
In-Reply-To: <80700.rc382878220@nixpkgs.nixlore.dev>
References: <80700@nixpkgs.nixlore.dev> <80700.rc382878220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80700#discussion_r382887729
X-GitHub-Login: cole-h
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

Probably something like the following (which is what I had before checking if somebody was already working on this... oops):

```
      # Adds missing cassert includes, fixing builds. This will be unnecessary
      # after 18.6 is released (which will contain this patch)
```
