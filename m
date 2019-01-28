From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.moderngl: init at 5.5.0
Date: Mon, 28 Jan 2019 13:53:13 +0000
Message-ID: <54737.rc251422093@nixpkgs.nixlore.dev>
In-Reply-To: <54737.rc251316194@nixpkgs.nixlore.dev>
References: <54737@nixpkgs.nixlore.dev> <54737.rc251316194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54737#discussion_r251422093
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moderngl/default.nix b/pkgs/development/python-modules/moderngl/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0x8xblc3zybp7jw9cscpm4r5pmmilj9l4yi1rkxyf0y80kchlxq4";
> +  };
> +
> +  disabled = !isPy3k;
> +
> +  propagatedBuildInputs = [ libGLU_combined libX11 ];

Used https://github.com/NixOS/nixpkgs/blob/f4811789605ee3fb1c069fd6c569aae32cd27d1e/pkgs/development/python-modules/pyopengl/default.nix as a template. The dependencies probably don't to be propagated. Not propagated would be `buildInputs`?
