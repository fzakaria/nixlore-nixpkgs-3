From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.moderngl: init at 5.5.0
Date: Thu, 07 Feb 2019 12:52:43 +0000
Message-ID: <54737.rc254668821@nixpkgs.nixlore.dev>
In-Reply-To: <54737.patch.f5bcd5cbbc4a@nixpkgs.nixlore.dev>
References: <54737@nixpkgs.nixlore.dev> <54737.patch.f5bcd5cbbc4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54737#discussion_r254668821
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moderngl/default.nix b/pkgs/development/python-modules/moderngl/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0x8xblc3zybp7jw9cscpm4r5pmmilj9l4yi1rkxyf0y80kchlxq4";
> +  };
> +
> +  disabled = !isPy3k;
> +
> +  buildInputs = [ libGLU_combined libX11 ];

In https://aur.archlinux.org/packages/python-moderngl-git/, they only use `libGL`. What did you infer these dependencies from?
