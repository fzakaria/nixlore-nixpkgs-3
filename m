From: "bow" <bow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_pypy.withPackages_can=E2=80=99t_import_packages?=
Date: Thu, 04 Jun 2026 19:06:56 +0000
Message-ID: <39356.c4625275462@nixpkgs.nixlore.dev>
In-Reply-To: <39356@nixpkgs.nixlore.dev>
References: <39356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39356#issuecomment-4625275462
X-GitHub-Login: bow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps useful for those passing by: I'm trying to troubleshoot a (perhaps unrelated) issue, but on nixos-26.05 (revision 6b316287bae2ee04c9b93c8c858d930fd07d7338), this import doesn't work for a different reason: [CVE-2025-47273](https://nvd.nist.gov/vuln/detail/CVE-2025-47273).

```
▶ nix-shell --pure -p 'pypy.withPackages (ps: [ps.pyyaml])' --run 'pypy -c "import yaml; print(yaml.__version__)"'

error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/snzg7swkp0vsd2qch9izsbmxnyb13ca0-source/pkgs/stdenv/generic/make-derivation.nix:647:11

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/snzg7swkp0vsd2qch9izsbmxnyb13ca0-source/pkgs/stdenv/generic/make-derivation.nix:718:11:
          717|           depsHostHost = hostHostOutputs;
          718|           buildInputs = hostTargetOutputs;
             |           ^
          719|           depsTargetTarget = targetTargetOutputs;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'pypy2.7-setuptools-44.0.0' in /nix/store/snzg7swkp0vsd2qch9izsbmxnyb13ca0-source/pkgs/development/python2-modules/setuptools/default.nix:79 because it is marked as insecure

       Known issues:
        - CVE-2025-47273

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘pypy2.7-setuptools-44.0.0’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "pypy2.7-setuptools-44.0.0"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘pypy2.7-setuptools-44.0.0’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "pypy2.7-setuptools-44.0.0"
              ];
            }
```

The pypy3 counterpart worked fine though:
```
▶ nix-shell --pure -p 'pypy3.withPackages (ps: [ps.pyyaml])' --run 'pypy3 -c "import yaml; print(yaml.__version__)"'
6.0.3
```

I'm aware the original issue is about pypy, but [they seem to be related at some point](https://github.com/NixOS/nixpkgs/blob/e2b7d78911b0bdcd4f561d4c6b815455ef72afb4/pkgs/build-support/writers/test.nix#L181-L199).
