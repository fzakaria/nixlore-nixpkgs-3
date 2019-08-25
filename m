From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.moderngl_window: init at 1.2.0
Date: Sun, 25 Aug 2019 12:32:40 +0000
Message-ID: <67399.rc317396146@nixpkgs.nixlore.dev>
In-Reply-To: <67399.patch.83a03193c77b@nixpkgs.nixlore.dev>
References: <67399@nixpkgs.nixlore.dev> <67399.patch.83a03193c77b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67399#discussion_r317396146
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moderngl_window/default.nix b/pkgs/development/python-modules/moderngl_window/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  propagatedBuildInputs = [ numpy moderngl pyglet pillow pyrr ];
> +
> +  disabled = !isPy3k;
> +
> +  # Tests need a display to run.
> +  doCheck = false;
> +  checkInputs = [ pytest ];

Any reason to include ``checkInputs`` when you disable the tests?
