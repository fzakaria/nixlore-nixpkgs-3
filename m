From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libelf required by some module compilation (on kernel >= 4.14.9)
Date: Fri, 29 Dec 2017 14:07:39 +0000
Message-ID: <33166.rc159064626@nixpkgs.nixlore.dev>
In-Reply-To: <33166.patch.16d09b7ecec4@nixpkgs.nixlore.dev>
References: <33166@nixpkgs.nixlore.dev> <33166.patch.16d09b7ecec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33166#discussion_r159064626
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/spl/default.nix b/pkgs/os-specific/linux/spl/default.nix
> @@ -25,7 +26,8 @@ let
>  
>        patches = [ ./const.patch ./install_prefix.patch ];
>  
> -      nativeBuildInputs = [ autoreconfHook ];
> +      nativeBuildInputs = [ autoreconfHook ]
> +        ++ optional (stdenv.lib.versionAtLeast kernel.version "4.14") libelf;

E.g. this would become just 
````
nativeBuildInputs = [ autoreconfHook ] ++ kernel.moduleBuildDependencies;
````
