From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib, treewide: Add `*Platform.extensions` and use it where possible
Date: Wed, 13 Sep 2017 17:45:43 +0000
Message-ID: <29282.rc138690660@nixpkgs.nixlore.dev>
In-Reply-To: <29282.patch.5aec3f96a268@nixpkgs.nixlore.dev>
References: <29282@nixpkgs.nixlore.dev> <29282.patch.5aec3f96a268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29282#discussion_r138690660
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/mesos/default.nix b/pkgs/applications/networking/cluster/mesos/default.nix
> @@ -193,7 +192,7 @@ in stdenv.mkDerivation rec {
>      mkdir -p $out/share/java
>      cp src/java/target/mesos-*.jar $out/share/java
>  
> -    MESOS_NATIVE_JAVA_LIBRARY=$out/lib/libmesos.${soext}
> +    MESOS_NATIVE_JAVA_LIBRARY=$out/lib/libmesos${stdenv.hostPlatform.extensions.sharedLibrary}

pfft, I prefered `.soext` 😝
