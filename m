From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dockerfile-parse: init at 0.0.13
Date: Sat, 05 Jan 2019 13:12:57 +0000
Message-ID: <53422.rc245477569@nixpkgs.nixlore.dev>
In-Reply-To: <53422@nixpkgs.nixlore.dev>
References: <53422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53422#discussion_r245477569
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-snappy/default.nix b/pkgs/development/python-modules/python-snappy/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildPythonPackage, pythonPackages, fetchPypi, snappy }:

Don't use `pythonPackages` within `python-packages.nix`. `python` is already an available attribute so use that as parameter.
