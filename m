From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geojson: init at 2.3.0
Date: Sat, 19 May 2018 09:13:22 +0000
Message-ID: <40762.rc189429729@nixpkgs.nixlore.dev>
In-Reply-To: <40762.patch.2db356feb5f9@nixpkgs.nixlore.dev>
References: <40762@nixpkgs.nixlore.dev> <40762.patch.2db356feb5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40762#discussion_r189429729
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geojson/default.nix b/pkgs/development/python-modules/geojson/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "geojson";
> +  version = "2.3.0";
> +  name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
