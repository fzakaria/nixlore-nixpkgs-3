From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/openlist: init
Date: Sun, 19 Jul 2026 13:33:25 +0000
Message-ID: <543514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260719133325.azGXeMeuf_ciVeb5RIIrv_v2izmkFa2dcWXGdoEIF2g@z>

Add a NixOS module for OpenList, a file list program supporting multiple
storage providers, forked from Alist:
https://github.com/OpenListTeam/OpenList

This PR adds `services.openlist`: a hardened systemd service with a freeform
(RFC 42-style) settings submodule, `_secret` support via
`genJqSecretsReplacement` with systemd `LoadCredential`, TLS certificate/key
loading through systemd credentials, runtime configuration merging
(`mutableConfig`), and `extraPackages`/`extraFlags` options. It includes NixOS
manual documentation, a NixOS test, and a release notes entry.

### Automation disclosure

This PR description was machine-translated from Chinese to English using
Google Translate. I reviewed the translation and take responsibility for its
content.

Original Chinese
为 OpenList 添加 NixOS 模块。OpenList 是一个支持多种存储提供者的文件列表程序，fork 自 Alist：
https://github.com/OpenListTeam/OpenList

本 PR 新增 `services.openlist`：一个加固的 systemd 服务，包含自由格式（RFC 42 风格）的 settings 子模块、通过 `genJqSecretsReplacement` 与 systemd `LoadCredential` 支持 `_secret`、通过 systemd credentials 加载 TLS 证书/私钥、运行时配置合并（`mutableConfig`），以及 `extraPackages`/`extraFlags` 选项。还包括 NixOS 手册文档、NixOS 测试和 release notes 条目。

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/543514
base-commit: ab099c96daef4e8da02084d45a13f89c5cd65d4b
