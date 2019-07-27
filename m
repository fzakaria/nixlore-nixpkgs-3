From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/applespi: add experimental Linux support for MacBook keyboards
Date: Sat, 27 Jul 2019 20:56:55 +0000
Message-ID: <57419.rc307977463@nixpkgs.nixlore.dev>
In-Reply-To: <57419.patch.7ae9a881375b@nixpkgs.nixlore.dev>
References: <57419@nixpkgs.nixlore.dev> <57419.patch.7ae9a881375b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57419#discussion_r307977463
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/applespi/default.nix b/pkgs/os-specific/linux/applespi/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchgit, pkgs }:

Don't use `pkgs` in the parameters, always list the required packages. For kernel modules, adding `kernel` is the way to go.
