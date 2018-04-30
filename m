From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gams: init at 25.02
Date: Mon, 30 Apr 2018 18:38:11 +0000
Message-ID: <39603.rc185071618@nixpkgs.nixlore.dev>
In-Reply-To: <39603.rc184688630@nixpkgs.nixlore.dev>
References: <39603@nixpkgs.nixlore.dev> <39603.rc184688630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39603#discussion_r185071618
X-GitHub-Login: xeji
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

Still doesn't eval if the two config options aren't set (like on ofborg). You need to define safe defaults for both of them, as in ` license = config.gams.license or "someSensibleDefaultValue";`. Please verify that the package builds with these default values, in this case it should result in an unlicensed demo version using default options.
