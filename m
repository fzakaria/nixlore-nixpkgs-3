From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1: configure with more feature flags
Date: Tue, 29 Nov 2016 09:24:41 +0000
Message-ID: <18737.rc89968748@nixpkgs.nixlore.dev>
In-Reply-To: <18737.patch.d7afb872cda9@nixpkgs.nixlore.dev>
References: <18737@nixpkgs.nixlore.dev> <18737.patch.d7afb872cda9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18737#discussion_r89968748
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/secp256k1/default.nix b/pkgs/tools/security/secp256k1/default.nix
> @@ -1,32 +1,51 @@
> [...]
> +# experimental)
> +, enableECDH ? false
> +
> +# Enable libsecp256k1_jni (disabled by default because it requires a jdk,
> +# which is a large dependency)
> +, enableJNI ? false
> +
> +, ... }:

Small nitpick: `...` is not necessary here as `callPackage` will do the magic for you.
