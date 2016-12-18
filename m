From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtstyleplugins: init at 2016-12-01, kdecoration-viewer: init at 2015-08-20
Date: Sun, 18 Dec 2016 14:32:56 +0000
Message-ID: <21057.rc92942619@nixpkgs.nixlore.dev>
In-Reply-To: <21057.patch.bb63d4af9c60@nixpkgs.nixlore.dev>
References: <21057@nixpkgs.nixlore.dev> <21057.patch.bb63d4af9c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21057#discussion_r92942619
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kdecoration-viewer/default.nix b/pkgs/tools/misc/kdecoration-viewer/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, cmake, kde5, qtquickcontrols }:

Instead of importing `kde5`, you can import `ecm`, `qtquickcontrols`, etc. directly. Then you won't need the `with kde5;` after `buildInputs`. Also, `kde5.callPackage` will ensure that all your dependencies are compatible. Your package doesn't have many dependencies, so it's probably not a problem, but it could prevent problems in the future.
