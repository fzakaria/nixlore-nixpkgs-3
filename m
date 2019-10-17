From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zookeeper: Fix wrong paths in startup script
Date: Thu, 17 Oct 2019 09:49:22 +0000
Message-ID: <70314.rc335912230@nixpkgs.nixlore.dev>
In-Reply-To: <70314.rc335898335@nixpkgs.nixlore.dev>
References: <70314@nixpkgs.nixlore.dev> <70314.rc335898335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70314#discussion_r335912230
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zookeeper/default.nix b/pkgs/servers/zookeeper/default.nix
> @@ -19,14 +19,14 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/bin
>      cp -R bin/{zkCli,zkCleanup,zkEnv,zkServer}.sh $out/bin
>      patchShebangs $out/bin
> +    substituteInPlace $out/bin/zkServer.sh \
> +        --replace /bin/echo ${coreutils}/bin/echo \
> +        --replace "/usr/bin/env bash" ${bash}/bin/bash

I just blindly copied that, but you are right, this is not necessary; I have removed it. :-)
