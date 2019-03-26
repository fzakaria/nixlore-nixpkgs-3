From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Tue, 26 Mar 2019 14:28:47 +0000
Message-ID: <57947.rc269131670@nixpkgs.nixlore.dev>
In-Reply-To: <57947.patch.fb883a58df70@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev> <57947.patch.fb883a58df70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#discussion_r269131670
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -21,9 +21,9 @@ stdenvNoCC.mkDerivation rec {
>          sha256 = "1bf7i54iqlf7x7fn8kqwmi06g30sxr6nq3ac0r871i6g0p3y47sf";
>        });
>  
> -  buildInputs = if stdenvNoCC.isDarwin then [ undmg ] else [ rpmextract ];
> +  buildInputs = if stdenv.isDarwin then [ undmg tbb fixDarwinDylibNames ] else [ rpmextract ];

`fixDarwinDylibNames`, `rpmextract` and `undmg` should probably go to `nativeBuildInputs`. You could also add `darwin.cctools` there to provide you install_name_tool.
