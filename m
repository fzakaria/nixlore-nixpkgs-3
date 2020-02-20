From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qiskit-terra: init at 0.12.0
Date: Thu, 20 Feb 2020 18:28:31 +0000
Message-ID: <80464.rc382179088@nixpkgs.nixlore.dev>
In-Reply-To: <80464.rc381700702@nixpkgs.nixlore.dev>
References: <80464@nixpkgs.nixlore.dev> <80464.rc381700702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80464#discussion_r382179088
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-terra/default.nix b/pkgs/development/python-modules/qiskit-terra/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    cp -r $TMP/source/qiskit/schemas/examples $PACKAGEDIR/qiskit/schemas/
> +
> +    # run tests from Nix's $out path
> +    pushd $PACKAGEDIR
> +  '';
> +  postCheck = ''
> +    popd
> +  '';

With preCheck/postCheck commented out, pytest is run from the wrong directory so it fails.

I move the files to $PACKAGEDIR because pytest doesn't find the cythonized modules correctly otherwise. And there are some test files that expect to be located IN the test directories.
