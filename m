From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pykerberos, requests-kerberos, exchangelib
Date: Tue, 12 Jun 2018 17:12:33 +0000
Message-ID: <41892.rc194819791@nixpkgs.nixlore.dev>
In-Reply-To: <41892.patch.08db286889fd@nixpkgs.nixlore.dev>
References: <41892@nixpkgs.nixlore.dev> <41892.patch.08db286889fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41892#discussion_r194819791
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-kerberos/default.nix b/pkgs/development/python-modules/requests-kerberos/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, buildPythonPackage, requests, pykerberos, mock }:
> +
> +buildPythonPackage rec {
> +    pname = "requests-kerberos";
> +    version = "0.12.0";
> +    name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
