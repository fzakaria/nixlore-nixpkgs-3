From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] monero: tighten the sandbox
Date: Wed, 02 Dec 2026 22:20:02 +0000
Message-ID: <596832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596832
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202222002.9i4Ui7tyaRGNLwNuY2Hy0rXU6X6S9P3odXR83iw_ZmQ@z>

Completes the hardening that 7010563632fd started.

- SystemCallArchitectures=native.
- NoExecPaths=/ with ExecPaths=${builtins.storeDir}: nothing outside the store can be executed, so a file that reached the writable data directory cannot be run from there. The store stays executable because shared objects count as executable content and monerod, its libraries and ld.so all live in it. This is the same idiom webdav-server-rs and jackett already use.
- ProtectHome= is derived from dataDir instead of being fixed to true. dataDir is free-form and doubles as the daemon's home directory, so a chain below /home, /root or /run/user would have been masked away by the hardcoded value and monerod would have started on an empty database.
- Add comments why some settings are deliberately left alone: RandomX JIT-compiles proof-of-work verification, so MemoryDenyWriteExecute= kills the daemon at startup, and a public node cannot restrict PrivateNetwork= or IPAddressDeny=. Groups cannot be subtracted from a syscall allow list - systemd parses "SystemCallFilter=\"@system-service ~@resources\"" without complaining and then ignores the second entry - so @system-service stays as systemd defines it.
- Allow setting MONERO_RANDOMX_FULL_MEM to allow for standalone miners and not just the built in one to benefit from allocating the ~2GB RandomX dataset and prevent it being verified against just the 256MB cache.
- monerod runs its command console when it is started without --non-interactive, reading it from standard input; there is no tty requirement anywhere in that path (posix_daemonizer.inl -> t_daemon::run() -> epee's console_handlers_binder). With a systemd socket unit using ListenFIFO= and StandardInput=socket the operator can therefore drive the daemon - set_log, out_peers, save, ... - without exposing an administrative RPC endpoint: echo status | sudo tee /run/monerod/command_pipe systemd owns the FIFO and keeps a writer attached for as long as the unit is up. systemd's default SocketMode= is 0666, and the console takes commands a restricted RPC does not offer, so commandPipe.mode defaults to 0600.

Verified against monerod 0.18.5.4: with a FIFO opened O_RDWR on stdin, writing "status\n" makes the daemon answer "Height: ...". The generated units pass systemd-analyze verify and still score 1.3.

/cc @rnhmjoj

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596832
base-commit: 00a98051ecb70ca285ac643a6a2f255e9c602740
