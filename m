From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sat, 25 Sep 2021 18:37:27 +0000
Message-ID: <59999.rc716082790@nixpkgs.nixlore.dev>
In-Reply-To: <59999.rc716069814@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.rc716069814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r716082790
X-GitHub-Login: bb010g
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

I disliked it too, but the functions they're duplicated from are removed next commit, and it seemed like busywork.

These commits were originally merged, but splitting them up allowed the commit messages to get clearer.
