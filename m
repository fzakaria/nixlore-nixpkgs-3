From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.bigstringaf:_0.3.0_=E2=86=92_0.6.?= =?utf-8?q?0?=
Date: Sat, 12 Oct 2019 14:47:33 +0000
Message-ID: <70955.rc334241022@nixpkgs.nixlore.dev>
In-Reply-To: <70955.rc334153783@nixpkgs.nixlore.dev>
References: <70955@nixpkgs.nixlore.dev> <70955.rc334153783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70955#discussion_r334241022
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/httpaf/default.nix b/pkgs/development/ocaml-modules/httpaf/default.nix
> @@ -11,14 +11,14 @@ buildDunePackage rec {
>      sha256 = "0i2r004ihj00hd97475y8nhjqjln58xx087zcjl0dfp0n7q80517";
>    };
>  
> -  buildInputs = [ alcotest ];
> +  buildInputs = lib.optional doCheck alcotest;

buildInputs usually are meant to be used at runtime, if a store path gets added somehow during the build, then the package closure will include it.
