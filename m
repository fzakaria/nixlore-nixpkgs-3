From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.libtmux: disable tests failing on darwin
Date: Wed, 16 Dec 2026 12:39:54 +0000
Message-ID: <603184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603184
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216123954.VihoVXj9wlDmCZaCXnyJ3_ekZwciHpgjReD0bYxqc-U@z>

### Description of changes

`python3Packages.libtmux` 0.70.0 fails four tests on `aarch64-darwin`, so the package and its dependent `tmuxp` do not build there, and cache.nixos.org has no darwin substitute for either.

- `test_long_symlinked_tmpdir_is_measured_after_resolving`, `test_server_context_manager_spares_the_default_socket` and `test_server_sessions_missing_socket_returns_empty` create unix sockets under the build directory (`/nix/var/nix/builds/nix-<id>/pytest-of-<user>/...`); on darwin those paths measure 125–128 bytes and exceed the 103-byte kernel limit for unix socket paths, raising `libtmux.exc.SocketPathTooLong`.
- `test_unusable_tmux_tmpdir_falls_back_to_tmp` expects `/tmp/tmux-<uid>/dev`, but darwin resolves `/tmp` to `/private/tmp`.

### Things done

- [x] Made sure the commit is [conventional](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#conventional-commits)
- [x] Built the package for `aarch64-darwin` with these four tests skipped; the rest of the suite passes
- [ ] NixOS tests: not applicable

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603184
base-commit: 7fd7a0cce80298cc4499caa744093f94ccd30bee
