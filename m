From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Thu, 22 Oct 2020 20:20:06 +0000
Message-ID: <85810.rc510432751@nixpkgs.nixlore.dev>
In-Reply-To: <85810.rc510196933@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.rc510196933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r510432751
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manticore/default.nix b/pkgs/development/python-modules/manticore/default.nix
> @@ -0,0 +1,111 @@
> +{ lib
> +, buildPythonPackage
> +, capstone
> +, crytic-compile
> +, fetchFromGitHub
> +, pkgs

In the ``python-packages.nix``, write
``manticore = callPackage ... { inherit (pkgs) z3; };``
