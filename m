From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Tue, 31 Jul 2018 18:49:33 +0000
Message-ID: <43833.rc206643164@nixpkgs.nixlore.dev>
In-Reply-To: <43833.patch.f06942327ab6@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev> <43833.patch.f06942327ab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#discussion_r206643164
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -5,10 +5,21 @@
>  # rewritten to /nix/store/<hash>/bin/python.  Interpreters that are
>  # already in the store are left untouched.
> 
> -fixupOutputHooks+=('if [ -z "$dontPatchShebangs" -a -e "$prefix" ]; then patchShebangs "$prefix"; fi')
> +fixupOutputHooks+=('if [ -z "$dontPatchShebangs" -a -e "$prefix" ]; then patchShebangs "$prefix" HOST_PATH; fi')

This auto-logic should take into account that `dev` outputs will hold binaries for the buildPlatform. So something like:
````
if [ "$output" != out ] && [ "$output" = "${!outputDev}" ]; then
    patchShebangs --build ...
else
    patchShebangs --host ...
fi
````
