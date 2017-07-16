From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk8: armv7l support
Date: Sun, 16 Jul 2017 17:48:02 +0000
Message-ID: <27419.rc127612656@nixpkgs.nixlore.dev>
In-Reply-To: <27419.patch.00335098a5cd@nixpkgs.nixlore.dev>
References: <27419@nixpkgs.nixlore.dev> <27419.patch.00335098a5cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27419#discussion_r127612656
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5619,8 +5619,8 @@ with pkgs;
>      (lib.addMetaAttrs { outputsToInstall = [ "jre" ]; }
>        (openjdk7.jre // { outputs = [ "jre" ]; }));
>  
> -  jdk8 = openjdk8 // { outputs = [ "out" ]; };
> -  jre8 = lib.setName "openjre-${lib.getVersion pkgs.openjdk8.jre}"
> +  jdk8 = if stdenv.isArm then oraclejdk8 else openjdk8 // { outputs = [ "out" ]; };
> +  jre8 = if stdenv.isArm then oraclejre8 else lib.setName "openjre-${lib.getVersion pkgs.openjdk8.jre}"

I am not sure about this one. Is it a good idea to provided the closed variant only on a single platform, where other plattforms get openjdk? Is openjdk non-functional on ARM? If you want to have a shortcut to not having to compile jdk on your device, you can still use `packageOverrides`.
