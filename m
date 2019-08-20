From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 20 Aug 2019 18:48:03 +0000
Message-ID: <65480.rc315848200@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc315796156@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc315796156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r315848200
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,50 @@
> +{ mkDerivation, stdenv, lib, fetchFromGitHub
> +, qtbase, extra-cmake-modules, cpp-utilities, qtutilities
> +, cmake, kio, plasma-framework, qttools
> +, webviewProvider ? null
> +, jsProvider ? null
> +, enableKioPluginSupport ? false
> +, enablePlasmoidSupport  ? false
> +, systemdSupport ? true }:

That too, but mostly the "`}:` in separate line" part. But I tried to confirm my view that that is the standard way to do it, and it turns out there isn't really a consensus about that either.

I can't wait for a `nix-format` tool...
