From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sacad: init at 2.0.6
Date: Sat, 03 Feb 2018 08:05:16 +0000
Message-ID: <34458.rc165808421@nixpkgs.nixlore.dev>
In-Reply-To: <34458.patch.6dbfec433ae4@nixpkgs.nixlore.dev>
References: <34458@nixpkgs.nixlore.dev> <34458.patch.6dbfec433ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34458#discussion_r165808421
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/web_cache/default.nix b/pkgs/development/python-modules/web_cache/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchPypi, buildPythonPackage, isPy3k }:
> +
> +buildPythonPackage rec {
> +  pname = "web_cache";
> +  version = "1.0.2";
> +  name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
