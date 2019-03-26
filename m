From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.minio: init at 4.0.11
Date: Tue, 26 Mar 2019 06:50:47 +0000
Message-ID: <54972.rc268960878@nixpkgs.nixlore.dev>
In-Reply-To: <54972.patch.364cbd088ef5@nixpkgs.nixlore.dev>
References: <54972@nixpkgs.nixlore.dev> <54972.patch.364cbd088ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54972#discussion_r268960878
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minio/default.nix b/pkgs/development/python-modules/minio/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, buildPythonPackage, isPyPy, fetchFromGitHub
> +, urllib3, python-dateutil , pytz, faker, mock, nose }:
> +
> +buildPythonPackage rec {
> +  pname = "minio";
> +  version = "4.0.11";
> +
> +  src = fetchFromGitHub {

Please add a comment on why you're not using `fetchPypi`.
