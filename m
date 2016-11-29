From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1: configure with more feature flags
Date: Tue, 29 Nov 2016 09:24:45 +0000
Message-ID: <18737.rc89968762@nixpkgs.nixlore.dev>
In-Reply-To: <18737.patch.d7afb872cda9@nixpkgs.nixlore.dev>
References: <18737@nixpkgs.nixlore.dev> <18737.patch.d7afb872cda9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18737#discussion_r89968762
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/secp256k1/default.nix b/pkgs/tools/security/secp256k1/default.nix
> @@ -1,32 +1,51 @@
> [...]
>  
> -  configureFlags = [ "--enable-module-recovery" ];
> +  configureFlags =
> +    optionals enableECDH [ "--enable-module-ecdh" "--enable-experimental" ] ++
> +    optionals enableRecovery [ "--enable-module-recovery" ] ++
> +    optionals enableJNI [ "--enable-jni" ];
>  
>    preConfigure = "./autogen.sh";

You can remove this hook because `autoreconfHook` already does this in a new build phase.
