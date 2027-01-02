From: "lionmi" <lionmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] puddletag: change build format to pyproject
Date: Sat, 02 Jan 2027 15:59:29 +0000
Message-ID: <610665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610665
X-GitHub-Login: lionmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102155929.Js0npUbBLi3aa5vVnWG9XAdlHrJyTAn20nO65B9Q0xE@z>

Build failed on master (11059ad89cac3bcc4be50a035eeceb52e0545eec) with `No module named 'packaging'`.
I changed the build format from `format = "setuptools"` to `pyproject = true`, which fixed the error.

The root cause seems to be elsewhere:
- `wheel` 0.48.0 needs `packaging` which isn't provided by pythonRelaxDepsHook.
- With the pyproject format, `packaging` is added through pythonRuntimeDepsCheckHook.

Still the manual ([buildPythonPackage parameters](https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters)) lists the other build formats as deprecated so I figured I add this PR.

Details

       > adding 'puddletag-2.5.0.dist-info/licenses/LICENSE'
       > adding 'puddletag-2.5.0.dist-info/METADATA'
       > adding 'puddletag-2.5.0.dist-info/WHEEL'
       > adding 'puddletag-2.5.0.dist-info/top_level.txt'
       > adding 'puddletag-2.5.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > /build/source/dist /build/source
       > Unpacking to: unpacked/puddletag-2.5.0...OK
       > Traceback (most recent call last):
       >   File "<frozen runpy>", line 203, in _run_module_as_main
       >   File "<frozen runpy>", line 88, in _run_code
       >   File "/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/__main__.py", line 25, in <module>
       >     main()
       >     ~~~~^^
       >   File "/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/__main__.py", line 21, in main
       >     sys.exit(cli_main())
       >              ~~~~~~~~^^
       >   File "/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/_commands/__init__.py", line 167, in main
       >     args.func(args)
       >     ~~~~~~~~~^^^^^^
       >   File "/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/_commands/__init__.py", line 22, in pack_f
       >     from .pack import pack
       >   File "/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/_commands/pack.py", line 9, in <module>
       >     from packaging.version import InvalidVersion, Version
       > ModuleNotFoundError: No module named 'packaging'

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610665
base-commit: 722c7b2d8412f10822b6f9d133a8425b99de5b33
