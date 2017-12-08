From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move pluggy to separate module
Date: Fri, 08 Dec 2017 16:36:42 +0000
Message-ID: <32392.rc155819560@nixpkgs.nixlore.dev>
In-Reply-To: <32392.patch.9a97af098370@nixpkgs.nixlore.dev>
References: <32392@nixpkgs.nixlore.dev> <32392.patch.9a97af098370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32392#discussion_r155819560
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pluggy/default.nix b/pkgs/development/python-modules/pluggy/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pytest, six, doCheck ? true }:

doCheck should not be there. Its not used, and overriding that kind of attribute should be done with `overridePythonAttrs`.
