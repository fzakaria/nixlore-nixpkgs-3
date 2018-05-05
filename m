From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gams: init at 25.02
Date: Sat, 05 May 2018 08:07:03 +0000
Message-ID: <39603.rc186256049@nixpkgs.nixlore.dev>
In-Reply-To: <39603.patch.9668a66948cf@nixpkgs.nixlore.dev>
References: <39603@nixpkgs.nixlore.dev> <39603.patch.9668a66948cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39603#discussion_r186256049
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
> +    license = config.gams.license or null;
> +    optgams = config.gams.optgams or null;

I added a File suffix here for both, since it is not obvious what type is expected here.
