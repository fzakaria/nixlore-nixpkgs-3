From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libelf required by some module compilation (on kernel >= 4.14.9)
Date: Fri, 29 Dec 2017 15:50:53 +0000
Message-ID: <33166.rc159075549@nixpkgs.nixlore.dev>
In-Reply-To: <33166.rc159064626@nixpkgs.nixlore.dev>
References: <33166@nixpkgs.nixlore.dev> <33166.rc159064626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33166#discussion_r159075549
X-GitHub-Login: dguibert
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

yes, I'll update this branch very soon.
