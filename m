From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] healthchecks: 5.0.3 -> 5.1
Date: Mon, 28 Dec 2026 22:45:25 +0000
Message-ID: <608243.c8166759853@nixpkgs.nixlore.dev>
In-Reply-To: <608243@nixpkgs.nixlore.dev>
References: <608243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608243#issuecomment-8166759853
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608243 --include-pr 606231 --package nixosTests.healthchecks`
Commit: `fcfa70336831b86ab596c6625c17a7e5c6ac21aa`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.healthchecks

---

nixosTests.healthchecks
<pre>machine # [  898.802901] manage.py[11501]:   File &quot;/nix/store/vd264fybfks0a8n016dlzns3r8gld4iq-healthchecks-5.1/opt/healthchecks/hc/lib/webauthn.py&quot;, line 8, in &lt;module&gt;
machine # [  898.807155] manage.py[11501]:     from fido2.server import Fido2Server, reject_cross_origin
machine # [  898.808684] manage.py[11501]: ImportError: cannot import name &#x27;reject_cross_origin&#x27; from &#x27;fido2.server&#x27; (/nix/store/j1ypxdl4k4cwqgiv91756mmif7h6v5dp-python3.14-fido2-2.2.1/lib/python3.14/site-packages/fido2/server.py)
machine # [  898.908096] systemd[1]: healthchecks-migration.service: Main process exited, code=exited, status=1/FAILURE
machine # [  898.910178] systemd[1]: healthchecks-migration.service: Failed with result &#x27;exit-code&#x27;.
machine # [  898.913681] systemd[1]: Failed to start Healthchecks migrations.
machine # [  899.141671] systemd[1]: healthchecks-migration.service: Scheduled restart job, restart counter is at 375.
machine # [  899.148842] systemd[1]: Starting Healthchecks migrations...
[901.26s] !!! Traceback (most recent call last):
[901.84s] !!!   File &quot;&lt;string&gt;&quot;, line 2, in &lt;module&gt;
[901.84s] !!!     machine.wait_for_unit(&quot;healthchecks.target&quot;)
[901.84s] !!!
[901.84s] !!! RequestedAssertionFailed: action timed out after 900.15 seconds (timeout=900.0)
[901.84s] cleanup
[901.84s] kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 45 (/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14)
machine # [2026-12-28T20:16:32Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-28T20:16:32Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-28T20:16:32Z INFO  virtiofsd] Client disconnected, shutting down
[901.93s] (finished: cleanup, in 0.09 seconds)</pre>
