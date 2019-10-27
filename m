From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update pypi2nix
Date: Sun, 27 Oct 2019 08:18:15 +0000
Message-ID: <72052.rc339330434@nixpkgs.nixlore.dev>
In-Reply-To: <72052.patch.551ffbbfab10@nixpkgs.nixlore.dev>
References: <72052@nixpkgs.nixlore.dev> <72052.patch.551ffbbfab10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72052#discussion_r339330434
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsley/default.nix b/pkgs/development/python-modules/parsley/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "Parsley";
> +  version = "1.3";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0hcd41bl07a8sx7nmx12p16xprnblc4phxkawwmmy78n8y6jfi4l";
> +  };
> +  doCheck = false;

Why are the tests disabled? Include a comment in the expression explaining why the tests are disabled.
