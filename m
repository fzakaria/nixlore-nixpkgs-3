From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable musl support for ebtables
Date: Sun, 11 Nov 2018 20:42:03 +0000
Message-ID: <50242.rc232503575@nixpkgs.nixlore.dev>
In-Reply-To: <50242.patch.8a8698608cf0@nixpkgs.nixlore.dev>
References: <50242@nixpkgs.nixlore.dev> <50242.patch.8a8698608cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50242#discussion_r232503575
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ebtables/default.nix b/pkgs/os-specific/linux/ebtables/default.nix
> @@ -30,4 +53,4 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl2;
>      platforms = platforms.linux;
>    };
> -}
> +} // (if enableStatic then staticBuildOpts else {}))

Use optionalAttrs here for clarity.
