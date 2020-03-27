From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scikit-build: fix test bug on python3.8
Date: Fri, 27 Mar 2020 21:03:04 +0000
Message-ID: <83526.rc399536452@nixpkgs.nixlore.dev>
In-Reply-To: <83526.patch.c8dd83418949@nixpkgs.nixlore.dev>
References: <83526@nixpkgs.nixlore.dev> <83526.patch.c8dd83418949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83526#discussion_r399536452
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-build/default.nix b/pkgs/development/python-modules/scikit-build/default.nix
> @@ -56,6 +59,15 @@ buildPythonPackage rec {
>  
>    dontUseCmakeConfigure = true;
>  
> +  # scikit-build PR #458. Remove in version > 0.10.0
> +  patches = [
> +    (fetchpatch {
> +      name = "python38-platform_linux_distribution-fix-458";
> +      url = "https://patch-diff.githubusercontent.com/raw/scikit-build/scikit-build/pull/458.patch";

the pull url is not stable, as someone could still push to it
```suggestion
      url = "https://github.com/scikit-build/scikit-build/commit/faa7284e5bc4c72bc8744987acdf3297b5d2e7e4.patch";
```
