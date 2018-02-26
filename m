From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Android Cross compilation
Date: Mon, 26 Feb 2018 17:57:06 +0000
Message-ID: <35451.rc170679966@nixpkgs.nixlore.dev>
In-Reply-To: <35451.patch.2482e2858e7e@nixpkgs.nixlore.dev>
References: <35451@nixpkgs.nixlore.dev> <35451.patch.2482e2858e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35451#discussion_r170679966
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/androidndk-pkgs.nix b/pkgs/development/mobile/androidenv/androidndk-pkgs.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  gcc = wrapCCWith {
> +    cc = binaries;
> +    bintools = binutils;
> +    libc = targetAndroidndkPkgs.libraries;
> +    extraBuildCommands = lib.optionalString (targetPlatform.config == "arm-unknown-linux-androideabi") ''
> +        sed -E \
> +          -i $out/bin/${targetPlatform.config}-cc \

Doesn't hurt anything, but no reason to specify "-i" repeatedly.  But keep it if you like it aesthetically.
