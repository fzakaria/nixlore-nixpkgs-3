From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qiskit-aqua: init at 0.6.5
Date: Sat, 04 Apr 2020 09:36:40 +0000
Message-ID: <83447.rc403449029@nixpkgs.nixlore.dev>
In-Reply-To: <83447.patch.2553798f9320@nixpkgs.nixlore.dev>
References: <83447@nixpkgs.nixlore.dev> <83447.patch.2553798f9320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83447#discussion_r403449029
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aqua/default.nix b/pkgs/development/python-modules/qiskit-aqua/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "pyscf; sys_platform == 'linux' or (python_version < '3.8' and sys_platform != 'win32')" ""
> +
> +    # Add ImportWarning when running qiskit.chemistry (pyscf is a chemistry package) that pyscf is not included
> +    echo -e "\nimport warnings\ntry: import pyscf;\nexcept:\n    " \
> +      "warnings.warn('pyscf is not supported on Nixpkgs so some qiskit features will fail." \
> +        "You must install it yourself via pip or add it to your environment from the Nix User Repository.', ImportWarning)\n" \

It would be nice to give the user some starting point in case they want to find out more. You could link either this PR or the one where you tried to package `pyscf`.
