From: "dreverri" <dreverri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] LIBCLANG_PATH hook [updated]
Date: Fri, 04 Sep 2020 03:36:41 +0000
Message-ID: <85489.rc483366632@nixpkgs.nixlore.dev>
In-Reply-To: <85489.patch.920266a49802@nixpkgs.nixlore.dev>
References: <85489@nixpkgs.nixlore.dev> <85489.patch.920266a49802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85489#discussion_r483366632
X-GitHub-Login: dreverri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
> @@ -40,6 +40,7 @@ in rustPlatform.buildRustPackage rec {
>    '';
>  
>    nativeBuildInputs = [ pkgconfig clang ];
> +  bulidInputs = [ libclang ];

Should this be `buildInputs`?
