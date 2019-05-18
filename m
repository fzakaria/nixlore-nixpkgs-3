From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g2o: build g2o_viewer, libqglviewer: 2.6.3 -> 2.7.1
Date: Sat, 18 May 2019 16:23:45 +0000
Message-ID: <61655.rc285347904@nixpkgs.nixlore.dev>
In-Reply-To: <61655.rc285347745@nixpkgs.nixlore.dev>
References: <61655@nixpkgs.nixlore.dev> <61655.rc285347745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61655#discussion_r285347904
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12771,6 +12767,10 @@ in
>  
>      libopenshot-audio = callPackage ../applications/video/openshot-qt/libopenshot-audio.nix { };
>  
> +    libqglviewer = callPackage ../development/libraries/libqglviewer {

Why would I do that? The package is being defined within the `mkLibsForQt5` function, which allows building the package with multiple versions of Qt5 (and helps prevent accidental mixing of versions), while `libsForQt5` is the package set for the latest version of Qt5.
