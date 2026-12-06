From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/rustdesk: init module
Date: Sun, 06 Dec 2026 11:43:39 +0000
Message-ID: <598289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598289
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206114339.41TdU1SVkzlrsqF3ZVqP9iuFF-OwJNV2NDfTe_JK6pM@z>

Adds `programs.rustdesk` for running the RustDesk host — the side that gets
controlled — including unattended access.

The package has existed for a while, but enabling unattended access by hand
means writing a systemd unit for `rustdesk --service` with a specific set of
sandbox exceptions: the helper has to spawn the per-user server through sudo,
reach that user's X11/Wayland session, share `/tmp` for its IPC sockets, and be
able to create uinput devices and read KMS. Getting that wrong fails silently:
the service starts, and remote input or capture just does not work.

The module provides:

- `systemd.services.rustdesk`, running `rustdesk --service` as root with
  `PrivateTmp = false`, `KillMode = mixed`, `LimitNOFILE = 100000`, restart on
  failure, and the tools the helper shells out to (`loginctl`, `ps`, `pkill`,
  `getent`, `awk`, and `sudo` from `/run/wrappers`) in `$PATH`.
- `hardware.uinput`, so the virtual input devices can be created. The device
  itself is opened by the root service, so users do not need to join the
  `uinput` group.
- `GST_PLUGIN_SYSTEM_PATH_1_0` in the session environment: `--service` starts
  the user server by re-executing the real binary, which bypasses the package
  wrapper, so the GStreamer plugin path the wrapper sets would be lost and
  screen capture would fail.
- PulseAudio/PipeWire latency settings matching the upstream `.deb` service.

The package now exposes the test as `rustdesk-flutter.passthru.tests.rustdesk`.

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
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

### Automation disclosure

This PR description was machine-translated from Chinese to English using
Google Translate. I reviewed the translation and take responsibility for its
content.

Original Chinese
新增 `programs.rustdesk`，用于运行 RustDesk 的被控端，包括无人值守访问。

这个包已经存在一段时间了，但要手动开启无人值守访问，就得为 `rustdesk --service`
写一个 systemd unit，并精确放开一组沙箱限制：这个 helper 需要通过 sudo 拉起每个
用户的 server 进程、访问该用户的 X11/Wayland 会话、在 `/tmp` 里共享 IPC socket，
还要能创建 uinput 设备并读取 KMS。配错时的表现是静默的：服务能起来，但远程输入
或画面采集就是不工作。

模块提供：

- `systemd.services.rustdesk`：以 root 运行 `rustdesk --service`，设置
  `PrivateTmp = false`、`KillMode = mixed`、`LimitNOFILE = 100000`、失败重启，
  并在 `$PATH` 中提供 helper 会调用的工具（`loginctl`、`ps`、`pkill`、`getent`、
  `awk`，以及 `/run/wrappers` 里的 `sudo`）。
- `hardware.uinput`，以便创建虚拟输入设备。设备本身由 root service 打开，所以
  用户不需要加入 `uinput` 组。
- 在会话环境里设置 `GST_PLUGIN_SYSTEM_PATH_1_0`：`--service` 是通过重新执行真实
  二进制来启动用户 server 的，绕过了包的 wrapper，所以 wrapper 设置的 GStreamer
  插件路径会丢失，画面采集随之失败。
- PulseAudio/PipeWire 延迟参数，与上游 `.deb` 的服务保持一致。

包现在把测试暴露为 `rustdesk-flutter.passthru.tests.rustdesk`。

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
GitHub: https://github.com/NixOS/nixpkgs/pull/598289
base-commit: ab099c96daef4e8da02084d45a13f89c5cd65d4b
