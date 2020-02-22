From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qiskit-terra: init at 0.12.0
Date: Sat, 22 Feb 2020 18:55:02 +0000
Message-ID: <80464.rc382933331@nixpkgs.nixlore.dev>
In-Reply-To: <80464.patch.d3cdcb636fcf@nixpkgs.nixlore.dev>
References: <80464@nixpkgs.nixlore.dev> <80464.patch.d3cdcb636fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80464#discussion_r382933331
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-terra/default.nix b/pkgs/development/python-modules/qiskit-terra/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +  # Moves tests to $PACKAGEDIR/test. They can't be run from /build because of finding
> +  # cythonized modules and expecting to find some resource files in the test directory.
> +  preCheck = ''
> +    export PACKAGEDIR=$out/${python.sitePackages}
> +    echo "Moving Qiskit test files to package directory"
> +    cp -r $TMP/source/test $PACKAGEDIR
> +    cp -r $TMP/source/examples $PACKAGEDIR
> +    cp -r $TMP/source/qiskit/schemas/examples $PACKAGEDIR/qiskit/schemas/

not sure how large these are, but we should probably clean them up in the postCheck phase. Otherwise they will persist in the package
