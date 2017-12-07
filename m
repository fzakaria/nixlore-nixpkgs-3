From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enh/boost with numpy extension
Date: Thu, 07 Dec 2017 16:25:00 +0000
Message-ID: <32414.rc155570409@nixpkgs.nixlore.dev>
In-Reply-To: <32414.patch.dd3aacfe39be@nixpkgs.nixlore.dev>
References: <32414@nixpkgs.nixlore.dev> <32414.patch.dd3aacfe39be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32414#discussion_r155570409
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -10,7 +10,7 @@
>  , enablePIC ? false
>  , enableExceptions ? false
>  , enablePython ? hostPlatform == buildPlatform
> -, enableNumpy ? false, numpy ? null
> +, enableNumpy ? true

This should default to false. numpy/openblas/gfortran is a bit too much for a default boost installation.
