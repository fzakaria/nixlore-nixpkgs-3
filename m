From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Mon, 25 Mar 2019 22:54:19 +0000
Message-ID: <57947.rc268885723@nixpkgs.nixlore.dev>
In-Reply-To: <57947.rc267496605@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev> <57947.rc267496605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#discussion_r268885723
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -55,15 +55,19 @@ stdenvNoCC.mkDerivation rec {
>    dontStrip = true;
>    dontPatchELF = true;
>  
> +  # FIXME: On Darwin, we need fixDarwinDylibNames which does not seem

OK, I'm removing the fixed output then.
