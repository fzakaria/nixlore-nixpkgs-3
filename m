From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Thu, 30 Jan 2020 14:29:04 +0000
Message-ID: <78772.rc372980141@nixpkgs.nixlore.dev>
In-Reply-To: <78772.rc372499983@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.rc372499983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372980141
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  prePatch = ''
> +    # remove dependency on PyPi cmake package, which isn't in Nixpkgs
> +    substituteInPlace setup.py --replace ", 'cmake'" ""
> +
> +    # Add tests & test config to distribution
> +    echo "recursive-include test *" >> MANIFEST.in
> +    echo "include *.conf" >> MANIFEST.in

``scikit-build`` seems to build an sdist then install it. This seemed the easiest way to get the tests into $out.
