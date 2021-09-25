From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sat, 25 Sep 2021 16:46:32 +0000
Message-ID: <59999.rc716069814@nixpkgs.nixlore.dev>
In-Reply-To: <59999.patch.a1ed62e586a5@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.patch.a1ed62e586a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r716069814
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -150,6 +150,12 @@ with pkgs;
>  
>    appindicator-sharp = callPackage ../development/libraries/appindicator-sharp { };
>  
> +  canonicalize-jar = callPackage ../build-support/java/canonicalize-jar.nix { };
> +  canonicalize-jars-hook = makeSetupHook {

Maybe the commit that adds these hook and script should use them in `pkgs/build-support/release/functions.sh` somehow? I dislike that we have such code duplication.
