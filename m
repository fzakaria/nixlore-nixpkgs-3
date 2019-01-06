From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 3.2.1
Date: Sun, 06 Jan 2019 12:40:24 +0000
Message-ID: <48726.rc245507176@nixpkgs.nixlore.dev>
In-Reply-To: <48726.patch.8574da69b2eb@nixpkgs.nixlore.dev>
References: <48726@nixpkgs.nixlore.dev> <48726.patch.8574da69b2eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48726#discussion_r245507176
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmlsec/default.nix b/pkgs/development/python-modules/xmlsec/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, fetchFromGitHub, buildPythonPackage, pkgconfig, lxml, pkgs }:

We avoid passing in `pkgs`. Instead, use `inherit (pkgs) foo;` in `python-packages.nix`.
