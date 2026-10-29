From: "ekollof" <ekollof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] xepher: init at 1.2.0
Date: Thu, 29 Oct 2026 15:11:58 +0000
Message-ID: <580553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580553
X-GitHub-Login: ekollof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261029151158.Rwd5Kwl_MSzKWOOcJb7j4XUh7ob-_tjVgsMHksMfIyA@z>

Xepher is a WeeChat plugin for XMPP (OMEMO, MAM). Homepage: https://ekollof.github.io/xepher/

The WeeChat wrapper does not autoload C plugins from other packages. The package installs `xmpp.so` under `$out/lib/weechat/plugins/` and `passthru.tests.load-plugin` runs `/plugin load` against that path. Companion Python scripts are installed under `$out/share/weechat/python/`.

Built with `clangStdenv`. Upstream releases with Clang because GCC 16 treats `warn_unused_result` as an error under `-Werror`.

Built and tested on x86_64-linux with `sandbox = true`: `nix-build -A xepher -A xepher.tests.load-plugin`. The load test printed `Plugin "xmpp" loaded`.

Assisted-by: Grok Build (xAI Grok 4.7)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580553
base-commit: 397572da9ca78030eaaf4b69fd3321495acd1f44
