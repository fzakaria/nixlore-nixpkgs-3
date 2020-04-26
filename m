From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] khal: standardize derivation
Date: Sun, 26 Apr 2020 08:34:17 +0000
Message-ID: <85993.rc415254100@nixpkgs.nixlore.dev>
In-Reply-To: <85993.rc415252382@nixpkgs.nixlore.dev>
References: <85993@nixpkgs.nixlore.dev> <85993.rc415252382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85993#discussion_r415254100
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1585,6 +1585,13 @@ in {
> [...]
>    vdf = callPackage ../development/python-modules/vdf { };
>  
> +  vdirsyncer = disabledIf (!isPy3k) callPackage ../tools/misc/vdirsyncer {
> +    inherit (pkgs.darwin.apple_sdk.frameworks) CoreServices Security;
> +    inherit (pkgs) pkg-config openssl rustPlatform;
> +  };
> +
> +  vdirsyncerStable = disabledIf (!isPy3k) callPackage ../tools/misc/vdirsyncer/stable.nix { };

I'm not sure I understand what you mean "moving" because it's already in python-packages.nix, but I agree that using `buildPythonPackage` is more appropriate now.
