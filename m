From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] khal: standardize derivation
Date: Sun, 26 Apr 2020 08:25:52 +0000
Message-ID: <85993.rc415252382@nixpkgs.nixlore.dev>
In-Reply-To: <85993.patch.00ebca708f39@nixpkgs.nixlore.dev>
References: <85993@nixpkgs.nixlore.dev> <85993.patch.00ebca708f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85993#discussion_r415252382
X-GitHub-Login: FRidh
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

only *libraries* should be imported, not applications. Either move `vdirsyncer` under `python-modules` and make it use `buildPythonPackage`, or use `toPythonModule`. But please avoid that with pure Python packages because it would not make much sense. Here I argue moving `vdirsyncer` is the preferred solution.
