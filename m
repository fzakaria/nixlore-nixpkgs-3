From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] torch-mlir: init at unstable-2026-02-12
Date: Sun, 01 Mar 2026 01:07:32 +0000
Message-ID: <490242.rc2868101712@nixpkgs.nixlore.dev>
In-Reply-To: <490242@nixpkgs.nixlore.dev>
References: <490242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490242#discussion_r2868101712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260301010732.AY5K9Ggbd41nbWL9zhcO3MkCLMzzKjblc0lhFBbU4yw@z>

> diff --git a/pkgs/by-name/to/torch-mlir/package.nix b/pkgs/by-name/to/torch-mlir/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    for component in torch-mlir-headers torch-mlir-opt torch-mlir-lsp-server TorchMLIRPythonModules; do
> +      cmake --install build --prefix "$out" --component "$component"
> +    done
> +
> +    if [ -d "$out/python_packages" ]; then

Please make this conditional on some nix variable
