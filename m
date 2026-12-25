From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neutarr: init at 1.12.0
Date: Fri, 25 Dec 2026 09:55:57 +0000
Message-ID: <606896.rc5054215814@nixpkgs.nixlore.dev>
In-Reply-To: <606896.rc5047608408@nixpkgs.nixlore.dev>
References: <606896@nixpkgs.nixlore.dev> <606896.rc5047608408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606896#discussion_r5054215814
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neutarr/package.nix b/pkgs/by-name/ne/neutarr/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  '';
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    runHook preCheck
> +    "${python.interpreter}" -m unittest discover -s tests
> +    runHook postCheck
> +  '';

NeutArr is an application only, not a Python library: upstream's pyproject.toml sets `package-mode = false` and does not build/install a wheel or expose Python bindings, so there is no separate Python module to package. The package is now rewritten with `python3Packages.buildPythonApplication` (`format = "other"`, `dontCheckPythonMetadata = true`) and dependencies passed through `dependencies`/`makePythonPath`, which also avoids the ad-hoc `withPackages` wrapper.
