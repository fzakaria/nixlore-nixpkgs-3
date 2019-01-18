From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 18 Jan 2019 00:38:36 +0000
Message-ID: <53782.rc248892987@nixpkgs.nixlore.dev>
In-Reply-To: <53782.patch.bffc32260ffe@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.patch.bffc32260ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r248892987
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bidict/default.nix b/pkgs/development/python-modules/bidict/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  # hypothesis-pytest is not needed
> +  patches = [ ./hypothesis_pytest.patch ];
> +
> +  nativeBuildInputs = [ setuptools_scm ];
> +  propagatedBuildInputs = [ sphinx ];
> +

I don't see the test being ran in the build output.
Checked the tarball and they're at `tests`.
