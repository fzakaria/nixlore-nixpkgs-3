From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dipy: init at 1.1.1
Date: Wed, 25 Mar 2020 20:04:05 +0000
Message-ID: <83359.rc398134307@nixpkgs.nixlore.dev>
In-Reply-To: <83359.rc398131740@nixpkgs.nixlore.dev>
References: <83359@nixpkgs.nixlore.dev> <83359.rc398131740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83359#discussion_r398134307
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dipy/default.nix b/pkgs/development/python-modules/dipy/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "dipy";
> +  version = "1.1.1";
> +
> +  disabled = isPy27;
> +
> +  src = fetchFromGitHub {
> +    owner  = pname;

I don't exactly understand this criticism (you might always in future decide to weaken the set of equalities satisfied by your program; also, the maintainer has intentionally chosen this owner name) but I'm happy to change it.
