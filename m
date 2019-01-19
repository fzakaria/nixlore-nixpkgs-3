From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qMasterPassword: init at 1.2.2
Date: Sat, 19 Jan 2019 18:01:50 +0000
Message-ID: <53452.rc249252492@nixpkgs.nixlore.dev>
In-Reply-To: <53452.patch.c53fe37d0e7f@nixpkgs.nixlore.dev>
References: <53452@nixpkgs.nixlore.dev> <53452.patch.c53fe37d0e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53452#discussion_r249252492
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qMasterPassword/default.nix b/pkgs/applications/misc/qMasterPassword/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, qt5, libX11, libXtst, openssl, libscrypt }:

https://nixos.org/nixpkgs/manual/#sec-language-qt

> Call your application expression using libsForQt5.callPackage instead of callPackage. Import dependencies unqualified, i.e., qtbase not qt5.qtbase. Do not import a package set such as qt5 or libsForQt5.
