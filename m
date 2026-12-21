From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Mon, 21 Dec 2026 19:25:37 +0000
Message-ID: <432632.rc5006660514@nixpkgs.nixlore.dev>
In-Reply-To: <432632.patch.df612d9a7353@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev> <432632.patch.df612d9a7353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#discussion_r5006660514
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221192537.iFy5Tu67JGxuNrCa0BmYCC7JKPvb2HxLOhHAjKy6ceQ@z>

> diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
> @@ -86,15 +101,87 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru = {
> +    tests.notebook =
> +      runCommand "evcxr-jupyter-notebook-test"
> +        {
> +          nativeBuildInputs = with python3.pkgs; [

```suggestion
          nativeBuildInputs = with python3Packages; [
```

Could we request `python3Packages` directly instead of accessing `python3.pkgs`?

This expression needs Python packages, so the direct argument makes that dependency clearer and lets `callPackage` supply the package set through Nixpkgs’ dependency splicing machinery. This is preferable for cross compilation.
