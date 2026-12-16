From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] miniupnpd: 2.3.10 -> 2.3.12
Date: Wed, 16 Dec 2026 13:49:39 +0000
Message-ID: <601946.r6372477359@nixpkgs.nixlore.dev>
In-Reply-To: <601946@nixpkgs.nixlore.dev>
References: <601946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601946#pullrequestreview-6372477359
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine, the tests issue are not new.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601946 --tests`
Commit: `c0c66915fc02861d312f5623b2ea205d4c1555b0`

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- miniupnpd.tests.bittorrent-integration (miniupnpd-nftables.tests.bittorrent-integration)
- miniupnpd.tests.upnp.iptables (miniupnpd-nftables.tests.upnp.iptables)

  ✅ 1 test built:

- miniupnpd.tests.upnp.nftables (miniupnpd-nftables.tests.upnp.nftables)

  ✅ 2 packages built:

- miniupnpd
- miniupnpd-nftables

---

miniupnpd.tests.bittorrent-integration
<pre>client1 # qemu-system-aarch64: terminating on signal 15 from pid 54 (/nix/store/dq4mi544md92pk74hiz99incqpsi53vr-python3-3.14.10/bin/python3.14)
client1 # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
client1 # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
client1 # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
[311.44s] kill QemuMachine (pid 56)
client2 # qemu-system-aarch64: terminating on signal 15 from pid 56 (/nix/store/dq4mi544md92pk74hiz99incqpsi53vr-python3-3.14.10/bin/python3.14)
client2 # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
client2 # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
client2 # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
[311.52s] kill QemuMachine (pid 57)
router # qemu-system-aarch64: terminating on signal 15 from pid 57 (/nix/store/dq4mi544md92pk74hiz99incqpsi53vr-python3-3.14.10/bin/python3.14)
router # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
router # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
router # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
[311.61s] kill QemuMachine (pid 58)
tracker # qemu-system-aarch64: terminating on signal 15 from pid 58 (/nix/store/dq4mi544md92pk74hiz99incqpsi53vr-python3-3.14.10/bin/python3.14)
tracker # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
tracker # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
tracker # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
[311.67s] (finished: cleanup, in 0.33 seconds)</pre>

miniupnpd.tests.upnp.iptables
<pre>[311.11s] !!!     router.wait_for_unit(&quot;miniupnpd&quot;)
[311.11s] !!!
[311.11s] !!! RequestedAssertionFailed: unit &quot;miniupnpd&quot; reached state &quot;failed&quot;
[311.11s] cleanup
[311.11s] kill QemuMachine (pid 56)
client1 # qemu-system-aarch64: terminating on signal 15 from pid 56 (/nix/store/dq4mi544md92pk74hiz99incqpsi53vr-python3-3.14.10/bin/python3.14)
client1 # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
client1 # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
client1 # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
[311.20s] kill QemuMachine (pid 54)
client2 # qemu-system-aarch64: terminating on signal 15 from pid 54 (/nix/store/dq4mi544md92pk74hiz99incqpsi53vr-python3-3.14.10/bin/python3.14)
client2 # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
client2 # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
client2 # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
[311.25s] kill QemuMachine (pid 55)
router # qemu-system-aarch64: terminating on signal 15 from pid 55 (/nix/store/dq4mi544md92pk74hiz99incqpsi53vr-python3-3.14.10/bin/python3.14)
router # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
router # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
router # [2026-12-16T13:47:54Z INFO  virtiofsd] Client disconnected, shutting down
[311.34s] (finished: cleanup, in 0.23 seconds)</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
