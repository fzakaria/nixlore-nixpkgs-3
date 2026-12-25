From: "fulsomenko" <fulsomenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kanban: allow local networking in the darwin sandbox
Date: Fri, 25 Dec 2026 14:32:41 +0000
Message-ID: <607238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607238
X-GitHub-Login: fulsomenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Description

Adds `__darwinAllowLocalNetworking = true` to the kanban package.

The kanban test suite binds loopback sockets — `kanban-server`'s `TestServer` / stub-server harness (`TcpListener::bind("127.0.0.1:0")` in `test_helpers/stub_server.rs`) and the `kanban-backend-http` stub servers. Under the darwin sandbox (`sandbox-exec`, as used by the nixpkgs-review runners) loopback binds are denied with `EPERM`, so **checkPhase** fails on sandboxed `aarch64-darwin` builders while `x86_64-linux` and `aarch64-linux` build fine. That is why the auto-update PRs (e.g. #594918) go red on `aarch64-darwin` only.

`__darwinAllowLocalNetworking` permits loopback under the darwin sandbox — the same escape hatch hundreds of other packages use. It is a darwin-only attribute (no effect on Linux builds) and version-independent, so it applies to the current package and to every future version bump; it is orthogonal to the version/hash changes in auto-update PRs like #604843.

#### Things done

- [x] Change is a darwin-sandbox-only attribute; no effect on `x86_64-linux` / `aarch64-linux`
- [x] Rebased onto current `master`; single commit touching only `pkgs/by-name/ka/kanban/package.nix`
- [ ] Built on sandboxed `aarch64-darwin` — to be confirmed by nixpkgs CI / nixpkgs-review (this attribute is the standard escape hatch for the loopback `EPERM` in `checkPhase`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607238
base-commit: de31a3e615f43ac2c018b16c15187dd2306f27bc
