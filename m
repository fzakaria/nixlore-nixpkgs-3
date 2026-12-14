From: "joonhoekim" <joonhoekim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mailpit: only build mailpit and sendmail
Date: Mon, 14 Dec 2026 06:09:40 +0000
Message-ID: <602201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602201
X-GitHub-Login: joonhoekim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Found: while building a profile, a `bin/gen` conflict made it fail:

   ```
   pkgs.buildEnv error: two given paths contain a conflicting subpath:
     `/nix/store/...-mailpit-1.34.1/bin/gen' and
     `/nix/store/...-lefthook-2.2.4/bin/gen'
   ```
2. `$out/bin/gen` is not a command users run; it is a developer CLI (`internal/openapi/gen`, the OpenAPI doc generator).
3. Fix: set `subPackages = [ "." "sendmail" ]` so that only `mailpit` and `sendmail` are built and `bin/gen` is no longer installed. On its own this is usually harmless, but at least lefthook has the same problem (#602202), and when two such packages are installed together their files conflict and the build fails.

   `$out/bin` before: `gen`, `mailpit`, `sendmail` / after: `mailpit`, `sendmail`

Side note: a check for whether a `bin/gen` like this is really meant to be installed could be useful, especially for Go packages.

---

Original (Korean); the text above was machine-translated from it
1. 문제의 발견: 프로필을 빌드하는 중 `bin/gen` 충돌이 발견되어 실패했다.
2. `$out/bin/gen` 은 실제 사용되는 명령어가 아니라 개발 도구 CLI(`internal/openapi/gen`, OpenAPI 문서 생성기)이다.
3. 해결: `subPackages = [ "." "sendmail" ]` 로 `mailpit` 과 `sendmail` 만 빌드해 `bin/gen` 이 설치되지 않게 한다. 일반적으로 이 자체가 문제가 되지는 않지만, 적어도 lefthook 이 같은 문제를 갖고 있고(#602202), 이런 패키지 둘을 같이 설치하면 파일 간 충돌로 빌드가 실패한다.

참고: `bin/gen` 같은 것이 정말 설치되어야 하는 것인지 검사하는 과정이 유용할 수 있다. 특히 Go 에 대해.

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
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602201
base-commit: aed9f7d33327f51a075568af8aaf51921d9741da
