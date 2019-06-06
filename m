From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Thu, 06 Jun 2019 13:58:22 +0000
Message-ID: <61253.rc291196040@nixpkgs.nixlore.dev>
In-Reply-To: <61253.r246584792@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.r246584792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r291196040
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -1,35 +1,83 @@
> [...]
> +, libpng
> +, gstreamer
> +, wxGTK30
> +, python3Packages
>  }:
>  
> +let
> +wxGTK = wxGTK30.override { withGtk2 = false; withWebKit = true; };

This override needs to be moved to callPackage so that user can override these options `withGtk2`, `withWebKit`.
