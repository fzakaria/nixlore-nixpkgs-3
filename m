From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Tue, 27 Feb 2018 18:02:11 +0000
Message-ID: <30882.rc171012932@nixpkgs.nixlore.dev>
In-Reply-To: <30882.rc152260827@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev> <30882.rc152260827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r171012932
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -65,6 +69,16 @@ in rec {
>  
>    ubootTools = buildUBoot rec {
>      defconfig = "allnoconfig";
> +    # This is necessary otherwise the build fails with undefined symbols at link-time.

I am still seeing the failure on the current state of my branch after reverting this. I should probably this into my overlay, however, as I suspect it's something particular to my setup.
