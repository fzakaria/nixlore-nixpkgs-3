From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos ddclient: support multiple domains and run via systemd timer
Date: Fri, 16 Mar 2018 06:07:54 +0000
Message-ID: <36864.rc175004373@nixpkgs.nixlore.dev>
In-Reply-To: <36864.rc174031692@nixpkgs.nixlore.dev>
References: <36864@nixpkgs.nixlore.dev> <36864.rc174031692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36864#discussion_r175004373
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ddclient/default.nix b/pkgs/tools/networking/ddclient/default.nix
> @@ -25,7 +26,12 @@ buildPerlPackage rec {
>    '';
>  
>    installPhase = ''
> +    runHook preInstall

The thing is, this *is* the installation phase. From the perspective of "least surprising behaviour" I would assume installation is done in the ```installPhase```. If we do this in ```postInstall``` instead, somebody cannot override that phase without not having anything installed. 

I fully understand where you're coming from though - when people start messing with ```phases``` directly there is a high chance of someone breaking things or accidentally leaving out phases that should be run. But in this case this is actually doing the right thing (IMHO).
