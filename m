From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpclient: 3.7.1 -> 3.8.0
Date: Fri, 01 Jan 2027 00:00:16 +0000
Message-ID: <609710.c8268531475@nixpkgs.nixlore.dev>
In-Reply-To: <609710@nixpkgs.nixlore.dev>
References: <609710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609710#issuecomment-8268531475
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609710 --tests`
Commit: `a9eb8ebb595d4a895ba487f29127c47be0790681`

---
### `x86_64-linux`

  ✅ 1 test built:

- gpauth.tests.runtime-tls

  ✅ 2 packages built:

- gpauth
- gpclient

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- gpauth.tests.runtime-tls

  ✅ 2 packages built:

- gpauth
- gpclient

---
### `aarch64-darwin`

  ✅ 1 test built:

- gpauth.tests.runtime-tls

  ✅ 2 packages built:

- gpauth
- gpclient

---

gpauth.tests.runtime-tls
<pre>machine # [2026-12-31T23:59:03Z INFO  auth::webview::webview_auth] Loading auth request as URL: https://1**********1:4443/
machine # [2026-12-31T23:59:03Z INFO  auth::webview::webview_auth] Auth window setup completed
machine # MESA-EGL: warning: egl: failed to create dri2 screen
machine # MESA-EGL: warning: DRI2: failed to create screen
machine # MESA-EGL: warning: egl: failed to create dri2 screen
machine # MESA-EGL: warning: DRI2: failed to create screen
machine # [2026-12-31T23:59:11Z INFO  auth::webview::webview_auth] Raising auth window...
[146.88s] machine: output:
[146.89s] !!! Traceback (most recent call last):
[146.89s] !!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
[146.89s] !!!     output = machine.succeed(
[146.89s] !!!
[146.89s] !!! RequestedAssertionFailed: command `DISPLAY=:0 timeout 30s gpauth localhost --saml-request https://127.0.0.1:4443/ --ignore-tls-errors` failed (exit code 124)
[146.89s] cleanup
[146.89s] kill QemuMachine (pid 45)
machine # qemu-system-aarch64: terminating on signal 15 from pid 45 (/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11/bin/python3.14)
machine # [2026-12-31T23:59:17Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-31T23:59:17Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-31T23:59:17Z INFO  virtiofsd] Client disconnected, shutting down
[147.23s] (finished: cleanup, in 0.34 seconds)</pre>
