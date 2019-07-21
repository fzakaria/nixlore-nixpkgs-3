From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xygrib: init at 1.2.6.1
Date: Sun, 21 Jul 2019 15:03:49 +0000
Message-ID: <65085.rc305622520@nixpkgs.nixlore.dev>
In-Reply-To: <65085.patch.78eac95d233a@nixpkgs.nixlore.dev>
References: <65085@nixpkgs.nixlore.dev> <65085.patch.78eac95d233a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65085#discussion_r305622520
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xygrib/default.nix b/pkgs/applications/misc/xygrib/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, cmake, bzip2, qt5, libnova, proj, libpng, openjpeg, makeWrapper } :

see https://nixos.org/nixpkgs/manual/#ssec-qt-applications: you should not have qt5 as an argument here, and use `libsForQt5.callPackage` instead of `callPackage`
