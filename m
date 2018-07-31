From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Tue, 31 Jul 2018 19:32:25 +0000
Message-ID: <43833.rc206655748@nixpkgs.nixlore.dev>
In-Reply-To: <43833.rc206643164@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev> <43833.rc206643164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#discussion_r206655748
X-GitHub-Login: matthewbauer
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

Good ideas! thanks
