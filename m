From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get rid of gcc-cross-wrapper
Date: Wed, 24 May 2017 03:01:45 +0000
Message-ID: <26007.rc118153346@nixpkgs.nixlore.dev>
In-Reply-To: <26007.rc117883964@nixpkgs.nixlore.dev>
References: <26007@nixpkgs.nixlore.dev> <26007.rc117883964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26007#discussion_r118153346
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -10,6 +10,10 @@
>  , zlib ? null, extraPackages ? [], extraBuildCommands ? ""
>  , dyld ? null # TODO: should this be a setup-hook on dyld?
>  , isGNU ? false, isClang ? cc.isClang or false, gnugrep ? null
> +, # Prefix for binaries. Customarily ends with a dash separator.
> +  prefix ? stdenv.lib.optionalString (targetPlatform != hostPlatform)
> +                                     (targetPlatform.config + "-")

Ok it's fine as is if you can just override it when you need to
