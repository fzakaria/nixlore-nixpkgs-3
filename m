From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu63: init at 63.1
Date: Mon, 17 Dec 2018 01:24:25 +0000
Message-ID: <52416.rc242007122@nixpkgs.nixlore.dev>
In-Reply-To: <52416.patch.70b8ab6e7265@nixpkgs.nixlore.dev>
References: <52416@nixpkgs.nixlore.dev> <52416.patch.70b8ab6e7265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52416#discussion_r242007122
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10321,6 +10321,9 @@ in
>    } // (stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
>        stdenv = overrideCC stdenv gcc6; # with gcc-7: undefined reference to `__divmoddi4'
>      }));
> +  icu63 = callPackage ../development/libraries/icu/63.nix {
> +    nativeBuildRoot = buildPackages.icu63.override { buildRootOnly = true; };
> +  };

Will let ofborg tell me if I need gcc6 on i686 as above
