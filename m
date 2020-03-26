From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dipy: init at 1.1.1
Date: Thu, 26 Mar 2020 19:36:37 +0000
Message-ID: <83359.rc398841230@nixpkgs.nixlore.dev>
In-Reply-To: <83359.rc398131740@nixpkgs.nixlore.dev>
References: <83359@nixpkgs.nixlore.dev> <83359.rc398131740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83359#discussion_r398841230
X-GitHub-Login: drewrisinger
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

ack. Not 100% sure of why not, but it's a small enough style thing that I don't care to fight it, personally.
