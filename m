From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastdtw: init at 0.3.4
Date: Thu, 30 Jan 2020 19:48:17 +0000
Message-ID: <78868.rc373158075@nixpkgs.nixlore.dev>
In-Reply-To: <78868.rc373125533@nixpkgs.nixlore.dev>
References: <78868@nixpkgs.nixlore.dev> <78868.rc373125533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78868#discussion_r373158075
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastdtw/default.nix b/pkgs/development/python-modules/fastdtw/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [
> +    cython
> +    numpy
> +  ];
> +
> +  # Pypi's tarball doesn't contain tests
> +  doCheck = false;
> +  pythonImportsCheck = [ "fastdtw.fastdtw" ];

I tried that earlier today, but had trouble with pytest finding the ``fastdtw`` modules. ``fastdtw`` cython-izes several modules, and pytest tries to find them in /build/source/fastdtw/..., but the cython-ized code is elsewhere. Would appreciate recommendations.

https://github.com/NixOS/nixpkgs/pull/78868#issuecomment-580320472
