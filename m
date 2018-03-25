From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] bazel, tensorflow: enable Darwin source build
Date: Sun, 25 Mar 2018 02:56:35 +0000
Message-ID: <37608.rc176927239@nixpkgs.nixlore.dev>
In-Reply-To: <37608.rc176354861@nixpkgs.nixlore.dev>
References: <37608@nixpkgs.nixlore.dev> <37608.rc176354861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37608#discussion_r176927239
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -58,7 +61,8 @@ let
>      nativeBuildInputs = [ swig which ];
>  
>      buildInputs = [ python jemalloc openmpi glibcLocales numpy ]
> -      ++ lib.optionals cudaSupport [ cudatoolkit cudnn nvidia_x11 ];
> +      ++ lib.optionals cudaSupport [ cudatoolkit cudnn nvidia_x11 ]

Would it be a good idea to move the asserts at the top to meta.broken? (see https://github.com/NixOS/nixpkgs/issues/36229)
