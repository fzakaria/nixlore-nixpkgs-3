From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] 3to2: init at 1.1.1
Date: Tue, 25 Apr 2017 06:54:49 +0000
Message-ID: <25202.rc113118662@nixpkgs.nixlore.dev>
In-Reply-To: <25202.rc113117919@nixpkgs.nixlore.dev>
References: <25202@nixpkgs.nixlore.dev> <25202.rc113117919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25202#discussion_r113118662
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/3to2/default.nix b/pkgs/development/python-modules/3to2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "3to2";
> +  version = "1.1.1";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {

ah, no, they published a zip instead of a tar.gz. I still need to fix fetchPypi to try both since on PyPI you're allowed to upload either, but not both.
