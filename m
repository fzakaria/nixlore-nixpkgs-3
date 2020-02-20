From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qiskit-terra: init at 0.12.0
Date: Thu, 20 Feb 2020 03:07:43 +0000
Message-ID: <80464.rc381700702@nixpkgs.nixlore.dev>
In-Reply-To: <80464.patch.d3cdcb636fcf@nixpkgs.nixlore.dev>
References: <80464@nixpkgs.nixlore.dev> <80464.patch.d3cdcb636fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80464#discussion_r381700702
X-GitHub-Login: jonringer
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

it may be unnecessary to copy all the stuff to $out after https://github.com/NixOS/nixpkgs/pull/80595
