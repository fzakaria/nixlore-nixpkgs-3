From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] buildLinux: Add more overrides
Date: Wed, 31 Jan 2018 10:51:50 +0000
Message-ID: <34351.rc165016414@nixpkgs.nixlore.dev>
In-Reply-To: <34351.rc164481367@nixpkgs.nixlore.dev>
References: <34351@nixpkgs.nixlore.dev> <34351.rc164481367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34351#discussion_r165016414
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -27,8 +35,13 @@
>                         hostPlatform != stdenv.buildPlatform
>  , extraMeta ? {}
>  , hostPlatform
> +
> +# easy overrides to hostPlatform.platform members
> +, autoModules ? hostPlatform.platform.kernelAutoModules

Well, it's not so clear-cut; it also affects whether you get a kernel that has support for all the possible WiFi dongles, PCI cards, etc.

I'd say keep the `platform.kernelAutoModules` for now since indeed this is a large patch already.
