From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki: 1.46.3 -> 1.46.5
Date: Fri, 18 Dec 2026 20:11:56 +0000
Message-ID: <603978.c7852087090@nixpkgs.nixlore.dev>
In-Reply-To: <603978@nixpkgs.nixlore.dev>
References: <603978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603978#issuecomment-7852087090
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603978 --additional-package mediawiki.tests`
Commit: `5c341d8faa25f206d14cf63ca6111cd6d7dae062`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 2 packages failed to build:

- mediawiki.tests.mysql
- mediawiki.tests.postgresql

  ✅ 1 package built:

- mediawiki

---

mediawiki.tests.mysql
<pre>[0.58s] !!!         command=command,
[0.58s] !!!         ^^^^^^^^^^^^^^^^
[0.58s] !!!     ...&lt;2 lines&gt;...
[0.58s] !!!         timeout=as_timedelta(timeout) if timeout is not None else None,
[0.58s] !!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[0.58s] !!!     )
[0.58s] !!!     ^
[0.58s] !!!   File &quot;/nix/store/58kbbb897cq0cgnikn3zhz4ghrzy23b6-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2063, in _execute
[0.58s] !!!     container_pid = self.get_systemd_process
[0.58s] !!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
[0.58s] !!!   File &quot;/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/functools.py&quot;, line 1126, in __get__
[0.58s] !!!     val = self.func(instance)
[0.58s] !!!   File &quot;/nix/store/58kbbb897cq0cgnikn3zhz4ghrzy23b6-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2034, in get_systemd_process
[0.58s] !!!     raise MachineError(
[0.58s] !!!         f&quot;{self.name}: systemd-nspawn process exited unexpectedly&quot;
[0.58s] !!!     )
[0.58s] !!! test_driver.errors.MachineError: machine: systemd-nspawn process exited unexpectedly
[0.58s] cleanup
[0.58s] kill NspawnMachine (pid 53)
[0.58s] (finished: cleanup, in 0.00 seconds)</pre>
