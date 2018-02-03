From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AntTweakBar: init at 1.16
Date: Sat, 03 Feb 2018 00:12:12 +0000
Message-ID: <34540.rc165791979@nixpkgs.nixlore.dev>
In-Reply-To: <34540.patch.4a7ae5c6b79b@nixpkgs.nixlore.dev>
References: <34540@nixpkgs.nixlore.dev> <34540.patch.4a7ae5c6b79b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34540#discussion_r165791979
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/AntTweakBar/default.nix b/pkgs/development/libraries/AntTweakBar/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    url = "https://vorboss.dl.sourceforge.net/project/anttweakbar/AntTweakBar_116.zip";
> +    sha256 = "0z3frxpzf54cjs07m6kg09p7nljhr7140f4pznwi7srwq4cvgkpv";
> +  };
> +
> +  postPatch = "cd src";
> +  installPhase = ''
> +    mkdir -p $out/lib/
> +    cp -vi ../lib/{libAntTweakBar.so,libAntTweakBar.so.1,libAntTweakBar.a} $out/lib/

Any reason for `-vi`? Verbose copying is generally not used in Nixpkgs for installation; and you are copying to an empty directory anyway.
