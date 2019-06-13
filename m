From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages.pytest-watch: init at 4.2.0
Date: Thu, 13 Jun 2019 02:03:17 +0000
Message-ID: <63007.rc293181484@nixpkgs.nixlore.dev>
In-Reply-To: <63007.patch.cfd470dc5f88@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev> <63007.patch.cfd470dc5f88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007#discussion_r293181484
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-watch/default.nix b/pkgs/development/python-modules/pytest-watch/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, fetchPypi
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pytest-watch";
> +  version = "4.2.0";
> +  disabled = pythonOlder "3.5";

I think this supports python 2.7 https://github.com/joeyespo/pytest-watch/pull/95
