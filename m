From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sasview: init at 4.1.2
Date: Thu, 22 Mar 2018 06:32:58 +0000
Message-ID: <36852.rc176319022@nixpkgs.nixlore.dev>
In-Reply-To: <36852.patch.392def733b61@nixpkgs.nixlore.dev>
References: <36852@nixpkgs.nixlore.dev> <36852.patch.392def733b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36852#discussion_r176319022
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sasmodels/default.nix b/pkgs/development/python-modules/sasmodels/default.nix
> @@ -0,0 +1,23 @@
> +{lib, fetchgit, buildPythonPackage, pytest, numpy, scipy, matplotlib, docutils}:
> +
> +buildPythonPackage rec {
> +  name = "sasmodels-${version}";
> +  version = "0.96";
> +
> +  propagatedBuildInputs = [docutils matplotlib numpy pytest scipy];

test dependencies should not be propagated
