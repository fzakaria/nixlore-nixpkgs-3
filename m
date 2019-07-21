From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xygrib: init at 1.2.6.1
Date: Sun, 21 Jul 2019 14:58:54 +0000
Message-ID: <65085.rc305622329@nixpkgs.nixlore.dev>
In-Reply-To: <65085.patch.78eac95d233a@nixpkgs.nixlore.dev>
References: <65085@nixpkgs.nixlore.dev> <65085.patch.78eac95d233a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65085#discussion_r305622329
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xygrib/default.nix b/pkgs/applications/misc/xygrib/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0xzsm8pr0zjk3f8j880fg5n82jyxn8xf1330qmmq1fqv7rsrg9ia";
> +   };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ bzip2 qt5.full libnova proj openjpeg libpng makeWrapper ];
> +  cmakeFlags="-DOPENJPEG_INCLUDE_DIR=${openjpeg.dev}/include/openjpeg-2.3";
> +  postInstall = ''makeWrapper $out/XyGrib/XyGrib $out/bin/XyGrib'';

maybe simply `mv $out/Xygrib/Xygrib $out/bin` is enough (or `ln -s`) ?
