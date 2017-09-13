From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python-kivy: init at 1.10.0
Date: Wed, 13 Sep 2017 09:16:05 +0000
Message-ID: <29305.rc138565820@nixpkgs.nixlore.dev>
In-Reply-To: <29305.patch.fa37afb6e908@nixpkgs.nixlore.dev>
References: <29305@nixpkgs.nixlore.dev> <29305.patch.fa37afb6e908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29305#discussion_r138565820
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +# Rather than depending on a specific older version of Cython, we accept the
> +# off-chance of breakage:
> +# assert stdenv.lib.versionOlder self.cython.version "0.25.3";
> +
> +buildPythonPackage rec {
> +  name = "Kivy-1.10.0";
> +
> +  src = pkgs.fetchurl {

fetchPypi
