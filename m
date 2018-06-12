From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pykerberos, requests-kerberos, exchangelib
Date: Tue, 12 Jun 2018 17:12:24 +0000
Message-ID: <41892.rc194819744@nixpkgs.nixlore.dev>
In-Reply-To: <41892.patch.aa86f70d18a9@nixpkgs.nixlore.dev>
References: <41892@nixpkgs.nixlore.dev> <41892.patch.aa86f70d18a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41892#discussion_r194819744
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykerberos/default.nix b/pkgs/development/python-modules/pykerberos/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, fetchPypi, buildPythonPackage, krb5 }:
> +
> +buildPythonPackage rec {
> +    pname = "pykerberos";
> +    version = "1.2.1";
> +    name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
