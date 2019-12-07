From: "pashashocky" <pashashocky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.transformers: init at 2.2.1
Date: Sat, 07 Dec 2019 02:58:18 +0000
Message-ID: <75106.rc355095166@nixpkgs.nixlore.dev>
In-Reply-To: <75106.rc355039560@nixpkgs.nixlore.dev>
References: <75106@nixpkgs.nixlore.dev> <75106.rc355039560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75106#discussion_r355095166
X-GitHub-Login: pashashocky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentencepiece/default.nix b/pkgs/development/python-modules/sentencepiece/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +  pname = "sentencepiece";
> +  inherit (sentencepiece) version src meta;
> +
> +  postPatch = ''
> +    cd python
> +  '';
> +  buildInputs = [ sentencepiece ];
> +  nativeBuildInputs = [ pkgconfig ];

@jonringer yeah, i tried that too and it can't find the directory in that case: 

```
these derivations will be built:
  /nix/store/4k9rln87gj7sz91vh1hlgsqk4ard45gf-python3.7-sentencepiece-0.1.84.drv
  /nix/store/7q70rczzy68mfld2xh8cw4r80qci9s3p-python3.7-transformers-2.2.1.drv
  /nix/store/w3j539ak3h54sbfvp7w2r4gplag160h7-python3-3.7.5-env.drv
building '/nix/store/4k9rln87gj7sz91vh1hlgsqk4ard45gf-python3.7-sentencepiece-0.1.84.drv'...
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
unpacking sources
unpacking source archive /nix/store/y7a0kjka6gdlfdrqq9i32g78lvsc2287-source
source root is $sourceRoot/python
chmod: cannot access '$sourceRoot/python': No such file or directory
builder for '/nix/store/4k9rln87gj7sz91vh1hlgsqk4ard45gf-python3.7-sentencepiece-0.1.84.drv' failed with exit code 1
cannot build derivation '/nix/store/w3j539ak3h54sbfvp7w2r4gplag160h7-python3-3.7.5-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w3j539ak3h54sbfvp7w2r4gplag160h7-python3-3.7.5-env.drv' failed
```
