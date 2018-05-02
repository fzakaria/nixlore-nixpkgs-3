From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gams: init at 25.02
Date: Wed, 02 May 2018 08:58:44 +0000
Message-ID: <39603.rc185432469@nixpkgs.nixlore.dev>
In-Reply-To: <39603.rc184688630@nixpkgs.nixlore.dev>
References: <39603@nixpkgs.nixlore.dev> <39603.rc184688630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39603#discussion_r185432469
X-GitHub-Login: Scriptkiddi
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

Thanks for noticing, I added a option that if the variable should be undefined that its set to null
I was wondering where I should check if the var is defined right now im doing it in all-packages.nix since the chromium.nix is doing the same, but is that the right way to do it?
