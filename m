From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: add whitespace support for submission parameters
Date: Wed, 23 Dec 2026 03:33:53 +0000
Message-ID: <605285.c7978033251@nixpkgs.nixlore.dev>
In-Reply-To: <605285@nixpkgs.nixlore.dev>
References: <605285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605285#issuecomment-7978033251
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223033353.e15egtfda0waEcaYqICHUdPNvi1hbye4arLLUTuB2Ic@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605285 --additional-package postfix.tests`
Commit: `333b6504859f8f709668de00dee25047cabf1d2f`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- postfix.tests.postfix-raise-smtpd-tls-security-level

  ✅ 1 test built:

- postfix.tests.postfix

---

postfix.tests.postfix-raise-smtpd-tls-security-level
<pre>machine # [    8.344322] systemd[1]: Started Postfix mail server.
machine # [    8.744717] dhcpcd[742]: eth0: soliciting a DHCP lease
machine # [    8.921714] NET: Registered PF_PACKET protocol family
machine # [    8.782910] dhcpcd[742]: eth0: offered 10.0.2.15 from 10.0.2.2
machine # [    8.784973] dhcpcd[742]: eth0: probing address 10.0.2.15/24
[9.82s] machine: (finished: waiting for unit postfix.service, in 9.82 seconds)
[9.82s] machine: must succeed: check-config
[9.87s] machine: output:
[9.87s] !!! Traceback (most recent call last):
[9.87s] !!!   File &quot;&lt;string&gt;&quot;, line 2, in &lt;module&gt;
[9.87s] !!!     machine.succeed(&quot;check-config&quot;)
[9.87s] !!!
[9.87s] !!! RequestedAssertionFailed: command `check-config` failed (exit code 1)
[9.87s] cleanup
[9.87s] kill QemuMachine (pid 47)
machine # qemu-system-x86_64: terminating on signal 15 from pid 47 (/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14)
machine # [2026-12-23T03:33:46Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-23T03:33:46Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-23T03:33:46Z INFO  virtiofsd] Client disconnected, shutting down
[9.94s] (finished: cleanup, in 0.07 seconds)</pre>
