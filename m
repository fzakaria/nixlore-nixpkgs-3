From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gams: init at 25.02
Date: Fri, 27 Apr 2018 13:41:25 +0000
Message-ID: <39603.rc184689964@nixpkgs.nixlore.dev>
In-Reply-To: <39603.rc184688630@nixpkgs.nixlore.dev>
References: <39603@nixpkgs.nixlore.dev> <39603.rc184688630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39603#discussion_r184689964
X-GitHub-Login: lassulus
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

Ah, its the license file for running the software. You should add a module (take a look at nixos/modules/programs) to document the option.
