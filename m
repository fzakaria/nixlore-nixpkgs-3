From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 2.79b -> 2.80
Date: Tue, 30 Jul 2019 17:45:56 +0000
Message-ID: <65606.rc308854638@nixpkgs.nixlore.dev>
In-Reply-To: <65606.patch.67209e1b20ea@nixpkgs.nixlore.dev>
References: <65606@nixpkgs.nixlore.dev> <65606.patch.67209e1b20ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65606#discussion_r308854638
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -59,6 +60,7 @@ stdenv.mkDerivation rec {
>        "-DWITH_PYTHON_INSTALL=OFF"
>        "-DWITH_PYTHON_INSTALL_NUMPY=OFF"
>      ]
> +    ++ optional enableNumpy "-DPYTHON_NUMPY_PATH=${pythonPackages.numpy}/${python.sitePackages}"

When building from git in the past this seemed to be mandatory, I'll try again when I can download the file.
