From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nemu: init at 2.6.0
Date: Fri, 02 Apr 2021 10:12:39 +0000
Message-ID: <82004.rc606173337@nixpkgs.nixlore.dev>
In-Reply-To: <82004.patch.302773e58051@nixpkgs.nixlore.dev>
References: <82004@nixpkgs.nixlore.dev> <82004.patch.302773e58051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82004#discussion_r606173337
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nemu/default.nix b/pkgs/applications/misc/nemu/default.nix
> @@ -0,0 +1,107 @@
> +{ stdenv, config, lib, fetchFromGitHub
> +, cmake
> +, pkg-config
> +, gettext
> +, libpthreadstubs
> +, libudev

`libudev` is an alias to `udev`, switch to using `udev` so ofborg eval won't fail:

https://gist.github.com/GrahamcOfBorg/0f0eac15e861b506912834b1000a8133
