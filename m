From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python3 Packages - digi-xbee and srp
Date: Wed, 12 Feb 2020 07:32:12 +0000
Message-ID: <79688.rc378078973@nixpkgs.nixlore.dev>
In-Reply-To: <79688.patch.f839c63392cd@nixpkgs.nixlore.dev>
References: <79688@nixpkgs.nixlore.dev> <79688.patch.f839c63392cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79688#discussion_r378078973
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/digi-xbee/default.nix b/pkgs/development/python-modules/digi-xbee/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pyserial, srp, lib }:
> +
> +buildPythonPackage rec {
> +  pname = "digi-xbee";
> +  version = "1.3.0";

```suggestion
  version = "1.3.0";
  disabled = isPy27;
```
