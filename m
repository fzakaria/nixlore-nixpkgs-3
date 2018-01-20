From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Sat, 20 Jan 2018 14:02:32 +0000
Message-ID: <33673.rc162783402@nixpkgs.nixlore.dev>
In-Reply-To: <33673.patch.2b5a04edb61a@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev> <33673.patch.2b5a04edb61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#discussion_r162783402
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter/default.nix b/pkgs/applications/editors/jupyter/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  jupyterPath = pkgs.jupyterKernels.override {kernelDefinitions = kernelDefinitions; };
> +
> +in
> +
> +python3Packages.buildPythonApplication rec {
> +  inherit (python3Packages.notebook) pname version name src LC_ALL buildInputs propagatedBuildInputs checkPhase doCheck meta;
> +
> +  makeWrapperArgs = ["--set JUPYTER_PATH ${jupyterPath}"];

```
let
 ...
in with python3.pkgs; toPythonModule (notebook.override {
  makeWrapperArgs = ["--set JUPYTER_PATH ${jupyterPath}"];
});
```

`toPythonModule (buildPythonPackage {...})` is basically the same as `buildPythonApplication`. In this case I would go for the former, because the current approach requires keeping up with required attributes.
