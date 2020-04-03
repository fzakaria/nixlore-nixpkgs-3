From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qiskit-aqua: init at 0.6.5
Date: Fri, 03 Apr 2020 21:36:44 +0000
Message-ID: <83447.rc403348441@nixpkgs.nixlore.dev>
In-Reply-To: <83447.patch.2553798f9320@nixpkgs.nixlore.dev>
References: <83447@nixpkgs.nixlore.dev> <83447.patch.2553798f9320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83447#discussion_r403348441
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aqua/default.nix b/pkgs/development/python-modules/qiskit-aqua/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    quandl
> +    scikitlearn
> +  ];
> +
> +  postPatch = ''
> +    # Make pyscf optional, can be included at runtime via pip shell
> +    substituteInPlace setup.py \
> +      --replace "pyscf; sys_platform == 'linux' or (python_version < '3.8' and sys_platform != 'win32')" ""

How will that work at runtime? Imagine you're a user that just installed this package from nixpkgs and expects it to work. Will there be unexpected crashes? If so, we should patch in a proper error message explaining the situation.
