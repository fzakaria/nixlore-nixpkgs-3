From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] buildLinux: Add more overrides
Date: Mon, 29 Jan 2018 13:27:36 +0000
Message-ID: <34351.rc164429264@nixpkgs.nixlore.dev>
In-Reply-To: <34351.patch.f620b1b693ec@nixpkgs.nixlore.dev>
References: <34351@nixpkgs.nixlore.dev> <34351.patch.f620b1b693ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34351#discussion_r164429264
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
> +, preferBuiltin ? if (hostPlatform.platform ? kernelPreferBuiltin) then hostPlatform.platform.kernelPreferBuiltin else false

````
, preferBuiltin ? hostPlatform.platform.kernelPreferBuiltin or false
````
