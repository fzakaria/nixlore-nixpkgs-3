From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googleearth: 7.1 -> 7.3 and move to Qt5
Date: Wed, 18 Oct 2017 19:30:26 +0000
Message-ID: <30539.rc145517940@nixpkgs.nixlore.dev>
In-Reply-To: <30539.patch.cb86f6d12885@nixpkgs.nixlore.dev>
References: <30539@nixpkgs.nixlore.dev> <30539.patch.cb86f6d12885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30539#discussion_r145517940
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/googleearth/default.nix b/pkgs/applications/misc/googleearth/default.nix
> @@ -20,60 +23,81 @@ let
> [...]
> +
> +in stdenv.mkDerivation rec {
>    name = "googleearth-${version}";
> +  version = "7.3.0.3832";
>  
>    src = fetchurl {
> -    url = "https://dl.google.com/earth/client/current/google-earth-stable_current_${arch}.deb";
> +    url = "https://dl.google.com/earth/client/current/google-earth-pro-stable_current_${arch}.deb";

Is it possible to use a mirror here to prevent the silent updates by Google in future?
