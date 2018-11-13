From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Tue, 13 Nov 2018 06:31:56 +0000
Message-ID: <50293.rc232910871@nixpkgs.nixlore.dev>
In-Reply-To: <50293.patch.06c403e846dc@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev> <50293.patch.06c403e846dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#discussion_r232910871
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6203,6 +6201,10 @@ with pkgs;
>    volumeicon = callPackage ../tools/audio/volumeicon { };
>  
>    waf = callPackage ../development/tools/build-managers/waf { python = python3; };
> +  wafHook = makeSetupHook {
> +    deps = [ python ];
> +    substitutions = { inherit waf; };
> +  } ../development/tools/build-managers/waf/setup-hook.sh;

should wafHook live in pythonPackages ? or provide waf2Hook for python2 ? Maybe it's ok if you had no problem so far but I know at least one waf-based program (outside nixpkgs) that only supports python2
