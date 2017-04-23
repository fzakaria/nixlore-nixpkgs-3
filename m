From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radeon-profile: init at 20161221
Date: Sun, 23 Apr 2017 22:40:15 +0000
Message-ID: <24359.rc112846576@nixpkgs.nixlore.dev>
In-Reply-To: <24359.patch.9b1b22fcb634@nixpkgs.nixlore.dev>
References: <24359@nixpkgs.nixlore.dev> <24359.patch.9b1b22fcb634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24359#discussion_r112846576
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/radeon-profile/default.nix b/pkgs/tools/misc/radeon-profile/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, qt5, xorg }:

From the nixpkgs manual (http://nixos.org/nixpkgs/manual/#ssec-qt-applications):

> Dependencies should be imported unqualified, i.e. qtbase not qt5.qtbase. Do not import a package set such as qt5 or libsForQt5 into your package; although it may work fine in the moment, it could well break at the next Qt update.
