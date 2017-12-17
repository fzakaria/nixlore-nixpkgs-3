From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: init camxes at 0.2
Date: Sun, 17 Dec 2017 19:08:43 +0000
Message-ID: <32769.rc157376883@nixpkgs.nixlore.dev>
In-Reply-To: <32769.patch.935ea8dad24d@nixpkgs.nixlore.dev>
References: <32769@nixpkgs.nixlore.dev> <32769.patch.935ea8dad24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32769#discussion_r157376883
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/camxes/default.nix b/pkgs/development/python-modules/camxes/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, jre
> +, buildPythonPackage
> +, fetchPypi
> +, progressbar
> +}:
> +
> +let
> +  LEPL = buildPythonPackage rec {

No "private" packages in the Python packages set. This should be called from `python-packages.nix`.
