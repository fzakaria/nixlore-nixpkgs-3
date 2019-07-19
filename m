From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openrazer: init at 2.6.0
Date: Fri, 19 Jul 2019 01:43:17 +0000
Message-ID: <64552.rc305175085@nixpkgs.nixlore.dev>
In-Reply-To: <64552.patch.bcbadc5ba238@nixpkgs.nixlore.dev>
References: <64552@nixpkgs.nixlore.dev> <64552.patch.bcbadc5ba238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64552#discussion_r305175085
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/openrazer/driver.nix b/pkgs/os-specific/linux/openrazer/driver.nix
> @@ -0,0 +1,37 @@
> [...]
> +, fetchFromGitHub
> +, kernel
> +, stdenv
> +, utillinux
> +}:
> +
> +let
> +  common = import ../../../development/python-modules/openrazer/common.nix { inherit stdenv fetchFromGitHub; };

Yeah this feels wrong.  Any better way to share common.nix between `os-specific` and `python-modules`?
