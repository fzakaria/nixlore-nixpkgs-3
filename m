From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix 8 python packages in python-unstable
Date: Wed, 17 Jul 2019 01:25:29 +0000
Message-ID: <64952.rc304187034@nixpkgs.nixlore.dev>
In-Reply-To: <64952.patch.b923a708677b@nixpkgs.nixlore.dev>
References: <64952@nixpkgs.nixlore.dev> <64952.patch.b923a708677b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64952#discussion_r304187034
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glob2/default.nix b/pkgs/development/python-modules/glob2/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "glob2";
> +  version = "0.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "85c3dbd07c8aa26d63d7aacee34fa86e9a91a3873bc30bf62ec46e531f92ab8c";

Should be base32
