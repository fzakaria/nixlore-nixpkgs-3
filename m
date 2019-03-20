From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Wed, 20 Mar 2019 18:53:01 +0000
Message-ID: <57947.rc267496605@nixpkgs.nixlore.dev>
In-Reply-To: <57947.patch.fb883a58df70@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev> <57947.patch.fb883a58df70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#discussion_r267496605
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -55,15 +55,19 @@ stdenvNoCC.mkDerivation rec {
>    dontStrip = true;
>    dontPatchELF = true;
>  
> +  # FIXME: On Darwin, we need fixDarwinDylibNames which does not seem

Ofcorse, all this did was limit the build time dependencies for the path.
