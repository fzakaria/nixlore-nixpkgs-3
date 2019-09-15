From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Sun, 15 Sep 2019 11:59:20 +0000
Message-ID: <65247.rc324459267@nixpkgs.nixlore.dev>
In-Reply-To: <65247.patch.6f8f3edbda4f@nixpkgs.nixlore.dev>
References: <65247@nixpkgs.nixlore.dev> <65247.patch.6f8f3edbda4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247#discussion_r324459267
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/8.nix b/pkgs/development/compilers/openjdk/8.nix
> @@ -198,12 +218,7 @@ let
>        ln -s $jre/lib/openjdk/jre $out/jre
>      '';
>  
> -    # FIXME: this is unnecessary once the multiple-outputs branch is merged.
>      preFixup = ''
> -      prefix=$jre stripDirs "$STRIP" "$stripDebugList" "''${stripDebugFlags:--S}"
> -      patchELF $jre
> -      propagatedBuildInputs+=" $jre"

The JRE inputs need to be propagated to jdk as well to ensure that the `setJavaClassPath` hook is used.
This breaks for instance scalafmt and scalafix:

* https://hydra.nixos.org/build/100896633
* https://hydra.nixos.org/build/100895668

related to ZHF #68361
