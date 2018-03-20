From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml: init at 0.9.4
Date: Tue, 20 Mar 2018 17:36:14 +0000
Message-ID: <37469.rc175859208@nixpkgs.nixlore.dev>
In-Reply-To: <37469.patch.61e9bb0ed91e@nixpkgs.nixlore.dev>
References: <37469@nixpkgs.nixlore.dev> <37469.patch.61e9bb0ed91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37469#discussion_r175859208
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/toml/default.nix b/pkgs/development/python-modules/toml/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "toml";
> +  version = "0.9.4";
> +  name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
