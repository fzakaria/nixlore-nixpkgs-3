From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-tui: init at 0.6.0
Date: Wed, 13 Sep 2017 15:38:06 +0000
Message-ID: <29310.rc138657714@nixpkgs.nixlore.dev>
In-Reply-To: <29310.patch.753d114b3473@nixpkgs.nixlore.dev>
References: <29310@nixpkgs.nixlore.dev> <29310.patch.753d114b3473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29310#discussion_r138657714
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/s-tui/default.nix b/pkgs/tools/system/s-tui/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, pythonPackages }:
> +
> +pythonPackages.buildPythonPackage rec {
> +  name = "s-tui-${version}";
> +  version = "0.6.0";

The latest release on PyPI is 0.6.2. Please use `fetchPypi` to fetch it.
