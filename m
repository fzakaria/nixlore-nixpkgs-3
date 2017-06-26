From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 17:25:53 +0000
Message-ID: <26805.rc124069487@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc124067713@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc124067713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124069487
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -50,75 +50,22 @@ let
> [...]
> +  dynamicLinkerPat =
> +    /**/ if !nativeLibc then null
> +    else if targetPlatform.system == "i686-linux"     then "${libc_lib}/lib/ld-linux.so.2"
> +    else if targetPlatform.system == "x86_64-linux"   then "${libc_lib}/lib/ld-linux-x86-64.so.2"
> +    # ARM with a wildcard, which can be "" or "-armhf".
> +    else if targetPlatform.isArm32                    then "${libc_lib}/lib/ld-linux*.so.3"
> +    else if targetPlatform.system == "aarch64-linux"  then "${libc_lib}/lib/ld-linux-aarch64.so.1"
> +    else if targetPlatform.system == "powerpc-linux"  then "${libc_lib}/lib/ld.so.1"

You mean the `${libc_lib}/lib`? It isn't used in every single one because Darwin. I think the medicine is worse than the disease, were I try to abstract that.
