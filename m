From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pysnow: init at 0.7.14
Date: Mon, 10 Feb 2020 18:47:46 +0000
Message-ID: <79687.rc377248082@nixpkgs.nixlore.dev>
In-Reply-To: <79687.patch.13ca17f026de@nixpkgs.nixlore.dev>
References: <79687@nixpkgs.nixlore.dev> <79687.patch.13ca17f026de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79687#discussion_r377248082
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysnow/default.nix b/pkgs/development/python-modules/pysnow/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0a6ce8b5f247fbfe5a53829c2f22391161e88646742283f861bce32bfe1626f1";
> +  };
> +
> +  # https://pypi.org/project/pysnow/0.7.14/
> +  disabled = !(isPy27 || pythonAtLeast "3.5");

We do not support Python < 3.5, so this can be removed
