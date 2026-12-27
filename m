From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.filelock: fix riscv64-linux build
Date: Sun, 27 Dec 2026 15:15:58 +0000
Message-ID: <608037.rc5066981639@nixpkgs.nixlore.dev>
In-Reply-To: <608037.patch.521559078fbb@nixpkgs.nixlore.dev>
References: <608037@nixpkgs.nixlore.dev> <608037.patch.521559078fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608037#discussion_r5066981639
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227151558.qCPkBVvYDr5NlFJqoYhQDn1ceQcQKgpXqSoTM3SYGE4@z>

> diff --git a/pkgs/development/python-modules/filelock/default.nix b/pkgs/development/python-modules/filelock/default.nix
> @@ -29,6 +29,11 @@ buildPythonPackage (finalAttrs: {
>      substituteInPlace pyproject.toml \
>        --replace-fail '"python-sbom[hatch]>=0.1.2",' "" \
>        --replace-fail 'build.hooks.python-sbom = {}' ""
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isRiscV64 ''
> +    # 100-thread contention tests exceed their hard-coded 60 s timeout
> +    substituteInPlace tests/core/test_threading.py \
> +      --replace-fail "@pytest.mark.timeout(60)" "@pytest.mark.timeout(600)"

```suggestion
  # 100-thread contention tests exceed their hard-coded 60 s timeout
  + lib.optionalString stdenv.hostPlatform.isRiscV64 ''
    substituteInPlace tests/core/test_threading.py \
      --replace-fail \
        "@pytest.mark.timeout(60)" \
        "@pytest.mark.timeout(600)"
```
nit. Keep comments out of nix strings to avoid triggering unnecessary rebuilds when changing them.
