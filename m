From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia: init at 2.1_beta5
Date: Fri, 15 Nov 2019 13:39:28 +0000
Message-ID: <70389.rc346826437@nixpkgs.nixlore.dev>
In-Reply-To: <70389.rc344379872@nixpkgs.nixlore.dev>
References: <70389@nixpkgs.nixlore.dev> <70389.rc344379872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70389#discussion_r346826437
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5153,6 +5153,13 @@ in {
>  
>    transitions = callPackage ../development/python-modules/transitions { };
>  
> +  essentia = (toPythonModule (pkgs.essentia.override {
> +    pythonPackages = self;
> +    pythonSupport = true;
> +    # Use our gaia
> +    gaia = self.gaia;

~~Makes sense~~ I take back my words: I've managed to test which gaia derivation does it take and without `gaia = self.gaia` the default version of gaia is used..,

Never the less, `python3Packages.essentia` cannot be built without https://github.com/NixOS/nixpkgs/pull/69310 .
