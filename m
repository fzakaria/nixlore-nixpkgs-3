From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 20 Aug 2019 17:19:29 +0000
Message-ID: <65480.rc315809004@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc315803386@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc315803386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r315809004
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,50 @@
> +{ mkDerivation, stdenv, lib, fetchFromGitHub
> +, qtbase, extra-cmake-modules, cpp-utilities, qtutilities
> +, cmake, kio, plasma-framework, qttools
> +, webviewProvider ? null

From my poor experience in packaging and reading other packages' arguments, this is what I understood: If this argument is `null`, when added to the `buildInputs` list, it's as if it wasn't added at all and so the compilation will consider this optional requirement as missing.
