From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Tue, 21 Nov 2017 12:31:38 +0000
Message-ID: <30882.rc152260827@nixpkgs.nixlore.dev>
In-Reply-To: <30882.patch.eab6818c4a07@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev> <30882.patch.eab6818c4a07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r152260827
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

At least `ubootTools` builds on 2017.11 without this... Maybe it's been fixed.
