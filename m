From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia: init at 2.1_beta5
Date: Sat, 09 Nov 2019 08:14:13 +0000
Message-ID: <70389.rc344434187@nixpkgs.nixlore.dev>
In-Reply-To: <70389.rc344379872@nixpkgs.nixlore.dev>
References: <70389@nixpkgs.nixlore.dev> <70389.rc344379872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70389#discussion_r344434187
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

From some reason I get this error when inheriting `gaia`:

```
error: undefined variable 'gaia' at /var/src/nixpkgs/pkgs/top-level/python-packages.nix:5156:55
```

Where that line is where `essentia` is defined.
