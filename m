From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pantable: init at 0.12.2
Date: Fri, 27 Mar 2020 20:52:23 +0000
Message-ID: <55797.rc399531880@nixpkgs.nixlore.dev>
In-Reply-To: <55797.patch.7fe38c247e40@nixpkgs.nixlore.dev>
References: <55797@nixpkgs.nixlore.dev> <55797.patch.7fe38c247e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55797#discussion_r399531880
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/panflute/default.nix b/pkgs/tools/text/panflute/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, pythonAtLeast, isPy27, fetchPypi
> +, pyyaml, future, click, shutilwhich }:
> +
> +buildPythonPackage rec {
> +  pname = "panflute";
> +  version = "1.11.2";
> +
> +  disabled = ! pythonAtLeast "3.5" && !isPy27;

Confusing range, hard to read.
