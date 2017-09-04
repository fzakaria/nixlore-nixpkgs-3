From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix magic-wormhole
Date: Mon, 04 Sep 2017 06:53:42 +0000
Message-ID: <28947.rc136754044@nixpkgs.nixlore.dev>
In-Reply-To: <28947.patch.38e62a622df6@nixpkgs.nixlore.dev>
References: <28947@nixpkgs.nixlore.dev> <28947.patch.38e62a622df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28947#discussion_r136754044
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtorcon/default.nix b/pkgs/development/python-modules/txtorcon/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, GeoIP}:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";
> +  pname = "txtorcon";
> +  version = "0.19.3";
> +
> +  buildInputs = [ pytest mock lsof GeoIP ];

some if not all can go in `checkInputs`
