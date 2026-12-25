From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neutarr: init at 1.12.0
Date: Fri, 25 Dec 2026 09:55:58 +0000
Message-ID: <606896.rc5054215934@nixpkgs.nixlore.dev>
In-Reply-To: <606896.rc5047614203@nixpkgs.nixlore.dev>
References: <606896@nixpkgs.nixlore.dev> <606896.rc5047614203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606896#discussion_r5054215934
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neutarr/package.nix b/pkgs/by-name/ne/neutarr/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    makeWrapper "${python.interpreter}" "$out/bin/neutarr" \
> +      --add-flags "$appDir/main.py" \
> +      --set-default NEUTARR_VERSION "${finalAttrs.version}" \
> +      --set-default PYTHONDONTWRITEBYTECODE 1 \
> +      --set-default PYTHONUNBUFFERED 1
> +
> +    runHook postInstall
> +  '';

There is no installable Python package here: `package-mode = false` in upstream's pyproject.toml means poetry only declares the app's dependencies and does not build a distribution or bindings. The Python modules under `src/` are application code launched by `main.py`; they are copied into `$out/lib/neutarr` and run with the dependencies from `makePythonPath`.
