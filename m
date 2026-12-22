From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/fail2ban: various fixes
Date: Tue, 22 Dec 2026 22:39:56 +0000
Message-ID: <605958.c7970448427@nixpkgs.nixlore.dev>
In-Reply-To: <605958@nixpkgs.nixlore.dev>
References: <605958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605958#issuecomment-7970448427
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605958 --tests --package fail2ban`
Commit: `a513c39b544a80727b0bafefbd49dd2761106894`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- fail2ban.tests.fail2ban

  ✅ 1 package built:

- fail2ban

---

fail2ban.tests.fail2ban
<pre>[24.61s] machine: (finished: must succeed: fail2ban-client get custom-dropbear failregex, in 0.08 seconds)
[24.61s] machine: must succeed: fail2ban-client get custom-list failregex
[24.69s] machine: (finished: must succeed: fail2ban-client get custom-list failregex, in 0.08 seconds)
[24.70s] !!! Traceback (most recent call last):
[24.70s] !!!   File &quot;&lt;string&gt;&quot;, line 59, in &lt;module&gt;
[24.70s] !!!     t.assertIn(&quot;|- [0]: ^.*custom auth failure 1 from &lt;HOST&gt;$&quot;, regexes)
[24.70s] !!!
[24.70s] !!! RequestedAssertionFailed: &#x27;|- [0]: ^.*custom auth failure 1 from &lt;HOST&gt;$&#x27; not found in &#x27;The following regular expression are defined:\n|- [0]: ^.*custom auth failure 1 from (?:\\[?(?:(?:::f{4,6}:)?(?P&lt;ip4&gt;(?:\\d{1,3}\\.){3}\\d{1,3})|(?P&lt;ip6&gt;(?:[0-9a-fA-F]{1,4}::?|:){1,7}(?:[0-9a-fA-F]{1,4}|(?&lt;=:):)))\\]?|(?P&lt;dns&gt;[\\w\\-.^_]*\\w))$\n`- [1]: ^.*custom auth failure 2 from (?:\\[?(?:(?:::f{4,6}:)?(?P&lt;ip4&gt;(?:\\d{1,3}\\.){3}\\d{1,3})|(?P&lt;ip6&gt;(?:[0-9a-fA-F]{1,4}::?|:){1,7}(?:[0-9a-fA-F]{1,4}|(?&lt;=:):)))\\]?|(?P&lt;dns&gt;[\\w\\-.^_]*\\w))$\n&#x27;
[24.70s] cleanup
[24.70s] kill QemuMachine (pid 47)
client # qemu-system-x86_64: terminating on signal 15 from pid 47 (/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14)
client # [2026-12-22T22:39:48Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-12-22T22:39:48Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-12-22T22:39:48Z INFO  virtiofsd] Client disconnected, shutting down
[24.77s] kill QemuMachine (pid 48)
machine # qemu-system-x86_64: terminating on signal 15 from pid 48 (/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14)
machine # [2026-12-22T22:39:48Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-22T22:39:48Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-22T22:39:48Z INFO  virtiofsd] Client disconnected, shutting down
[24.87s] (finished: cleanup, in 0.17 seconds)</pre>
