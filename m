From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] buildLinux: Add more overrides
Date: Thu, 01 Feb 2018 19:00:54 +0000
Message-ID: <34351.rc165454720@nixpkgs.nixlore.dev>
In-Reply-To: <34351.rc164481367@nixpkgs.nixlore.dev>
References: <34351@nixpkgs.nixlore.dev> <34351.rc164481367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34351#discussion_r165454720
X-GitHub-Login: Ericson2314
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

Well conversely, could we just not add the extra parameters then? It looks like this PR does other things which are good/useful on their own.
