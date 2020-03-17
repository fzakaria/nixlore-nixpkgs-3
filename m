From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmidiarp: init at 0.6.5
Date: Tue, 17 Mar 2020 18:08:38 +0000
Message-ID: <82795.rc393874101@nixpkgs.nixlore.dev>
In-Reply-To: <82795.patch.75b4ce990a5d@nixpkgs.nixlore.dev>
References: <82795@nixpkgs.nixlore.dev> <82795.patch.75b4ce990a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82795#discussion_r393874101
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/qmidiarp/default.nix b/pkgs/applications/audio/qmidiarp/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv
> +, fetchgit
> +, automake
> +, autoreconfHook
> +, lv2
> +, pkg-config
> +, qt5

You should not take qt5 in argument, use libsForQt5.callPackage instead: see https://nixos.org/nixpkgs/manual/#sec-language-qt
