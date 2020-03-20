From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] haskellPackages.hoggl: fix build
Date: Fri, 20 Mar 2020 19:28:07 +0000
Message-ID: <82984.rc395848197@nixpkgs.nixlore.dev>
In-Reply-To: <82984.rc395840850@nixpkgs.nixlore.dev>
References: <82984@nixpkgs.nixlore.dev> <82984.rc395840850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82984#discussion_r395848197
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1485,4 +1485,13 @@ self: super: {
>      sha256 = "097wqn8hxsr50b9mhndg5pjim5jma2ym4ylpibakmmb5m98n17zp";
>    });
>  
> +  # hackage version does not support newer servant api
> +  hoggl = overrideSrc super.hoggl {
> +    src = pkgs.fetchFromGitHub {

Oh, yes, thanks! I totally forgot about the `appendPatch`/`fetchpatch` option. I'm trying to do (a) in the mean time https://github.com/markus1189/hoggl/issues/12
