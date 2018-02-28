From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Wed, 28 Feb 2018 19:02:36 +0000
Message-ID: <30882.rc171350585@nixpkgs.nixlore.dev>
In-Reply-To: <30882.rc152260827@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev> <30882.rc152260827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r171350585
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -65,6 +69,16 @@ in rec {
>  
>    ubootTools = buildUBoot rec {
>      defconfig = "allnoconfig";
> +    # This is necessary otherwise the build fails with undefined symbols at link-time.

Just let me know if you have an easy/simple reproducer of this for upstream U-Boot, I have fairly good knowledge of the codebase.
