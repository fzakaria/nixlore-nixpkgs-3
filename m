From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ghc:_don=E2=80=99t_add_libiconv_automatically?=
Date: Tue, 04 Dec 2018 12:48:34 +0000
Message-ID: <51455.rc238647526@nixpkgs.nixlore.dev>
In-Reply-To: <51455.patch.7a00e80329b5@nixpkgs.nixlore.dev>
References: <51455@nixpkgs.nixlore.dev> <51455.patch.7a00e80329b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51455#discussion_r238647526
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.2.nix b/pkgs/development/compilers/ghc/8.2.2.nix
> @@ -206,6 +206,8 @@ stdenv.mkDerivation (rec {
>      "--disable-large-address-space"
>    ];
>  
> +  dontAddExtraLibs = true;

Could you please add a comment in front of those attributes that explains what they accomplish and/or why they are needed?
