From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pantable: init at 0.12.2
Date: Fri, 27 Mar 2020 20:54:10 +0000
Message-ID: <55797.rc399532659@nixpkgs.nixlore.dev>
In-Reply-To: <55797.patch.3bf0e65c274f@nixpkgs.nixlore.dev>
References: <55797@nixpkgs.nixlore.dev> <55797.patch.3bf0e65c274f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55797#discussion_r399532659
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/pantable/default.nix b/pkgs/tools/text/pantable/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, pythonAtLeast, isPy27, fetchPypi
> +, panflute, backports_csv }:
> +
> +buildPythonPackage rec {
> +  pname = "pantable";
> +  version = "0.12.2";
> +
> +  disabled = ! pythonAtLeast "3.5" && !isPy27;

ditto on confusing
