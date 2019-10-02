From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: fix barbly
Date: Wed, 02 Oct 2019 14:44:39 +0000
Message-ID: <70222.rc330591988@nixpkgs.nixlore.dev>
In-Reply-To: <70222.patch.8cb29d4cf94b@nixpkgs.nixlore.dev>
References: <70222@nixpkgs.nixlore.dev> <70222.patch.8cb29d4cf94b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70222#discussion_r330591988
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -145,6 +145,10 @@ self: super: {
>      then addBuildDepend super.halive pkgs.darwin.apple_sdk.frameworks.AppKit
>      else super.halive;
>  
> +  barbly = if pkgs.stdenv.isDarwin
> +    then addBuildDepend super.barbly pkgs.darwin.apple_sdk.frameworks.AppKit
> +    else super.halive;

```suggestion
    else super.barbly;
```

Although since `barbly` only compiles on MacOSX, maybe you could just remove this `if` statement and add the builddepend unconditionally.
