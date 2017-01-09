From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeWrapper: postpone /share linking till final buildEnv
Date: Mon, 09 Jan 2017 23:22:38 +0000
Message-ID: <21771.rc95270065@nixpkgs.nixlore.dev>
In-Reply-To: <21771.rc95267723@nixpkgs.nixlore.dev>
References: <21771@nixpkgs.nixlore.dev> <21771.rc95267723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21771#discussion_r95270065
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix b/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix
> @@ -61,13 +61,9 @@ stdenv.mkDerivation {
>          fi
>      done
>  
> -    ln -s "$env/share" "$out"

That's true. What we should probably do, then, is to switch from `mkDerivation` to `buildEnv` and set `pathsToLink = [ "/share"]`. We can set up the wrappers in a `postBuild` script. Does that sound good?
