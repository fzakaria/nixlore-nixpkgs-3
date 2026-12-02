From: "jpavonabian" <jpavonabian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/espeakup: init module
Date: Wed, 02 Dec 2026 13:44:37 +0000
Message-ID: <596609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596609
X-GitHub-Login: jpavonabian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202134437.MuopkIFLVnP9hZvfXt4cDkh7e_Sn4iC6F4DCTCmkU3M@z>

Add the `services.espeakup` module. While the `espeakup` package exists, it cannot be easily enabled.
This would help address issue #30760. As a blind user, this removes some of the current barriers to using NixOS independently.
It loads `speakup_soft` and utilizes the `espeakup` systemd unit.
The `modprobe` command within the `espeakup` unit (version 0.90) has been removed, as it fails on NixOS when attempting to locate the module in its standard search path. In the upstream `espeakup` repository, this has been replaced by the use of `modprobe@speakup_soft.service`.
I have tested this both in a virtual machine (by generating an ISO) and on a laptop using that same ISO. The automated test `nixosTests.espeakup` passes.
I used Claude Opus 5.5 to assist in writing of the module's code. I fully understand it and can account for it; I have reviewed every line to ensure I know exactly what it does.
Original, spanish:
Añade el módulo services.espeakup. El paquete Espeakup existe, pero no puede activarse de forma sencilla.
Esto ayudaría con el issue #30760. Soy un usuario ciego, y esto soluciona parte de las barreras que existen actualmente para usar NixOS de forma autónoma para nosotros.
Carga speakup_soft y usa el unit systemd del propio espeakup.
Se anula el modprobe del unit de espeakup  (versión 0.90) porque falla en NixOS cuando trata de encontrarlo en su ruta de búsqueda habitual. En la rama principal de Espeakup lo han quitado y usan modprobe@speakup_soft.service.
Lo he probado tanto en una máquina virtual generando una iso como en un portátil con esa misma iso. El test automático nixosTests.espeakup  pasa.
He usado Claude Opus 5.5 para escribir el código del módulo. Lo entiendo y puedo defenderlo, sé qué hace cada línea, pues me he tomado el tiempo de revisarlo.
cc @ethindp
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
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596609
base-commit: 2956dd5a5c9fd463ecf9d16e6b39208db348ada5
