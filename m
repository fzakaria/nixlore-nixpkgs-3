From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gams: init at 25.02
Date: Fri, 27 Apr 2018 22:22:55 +0000
Message-ID: <39603.rc184819740@nixpkgs.nixlore.dev>
In-Reply-To: <39603.rc184688630@nixpkgs.nixlore.dev>
References: <39603@nixpkgs.nixlore.dev> <39603.rc184688630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39603#discussion_r184819740
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -637,6 +637,11 @@ with pkgs;
>  
>    genymotion = callPackage ../development/mobile/genymotion { };
>  
> +  gams = callPackage ../tools/misc/gams {
> +    license = config.gams.license;

This config option is also ok. It can be overwritten in ~/.nixpkgs/config.nix and also work on non-nixos systems.
