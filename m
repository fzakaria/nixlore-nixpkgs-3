From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get rid of gcc-cross-wrapper
Date: Tue, 23 May 2017 02:10:38 +0000
Message-ID: <26007.rc117883964@nixpkgs.nixlore.dev>
In-Reply-To: <26007.patch.12795a706852@nixpkgs.nixlore.dev>
References: <26007@nixpkgs.nixlore.dev> <26007.patch.12795a706852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26007#discussion_r117883964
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

Should this be an argument for cc-wrapper? If you want a different prefix shouldn't you change the targetPlatform?
