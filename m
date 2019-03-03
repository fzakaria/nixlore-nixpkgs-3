From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sage python upgrade fixes
Date: Sun, 03 Mar 2019 12:28:21 +0000
Message-ID: <56781.rc261864895@nixpkgs.nixlore.dev>
In-Reply-To: <56781.patch.9e3754786bd6@nixpkgs.nixlore.dev>
References: <56781@nixpkgs.nixlore.dev> <56781.patch.9e3754786bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56781#discussion_r261864895
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sagelib.nix b/pkgs/applications/science/math/sage/sagelib.nix
> @@ -65,11 +65,13 @@ buildPythonPackage rec {
> [...]
>      pkg-config
> +    pip # needed to query installed packages
>    ];
>  
>    buildInputs = [
>      gd
>      readline
> +    iml

@FRidh I don't understand why I need to add `iml` to `buildInputs` to make the build succeed. Its already in `nativeBuildInputs`, yet the build fails without it also being in `buildInputs`.
