From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: 45.39.3 -> 45.60.5
Date: Sat, 02 Jan 2027 03:54:58 +0000
Message-ID: <609749.c8298261687@nixpkgs.nixlore.dev>
In-Reply-To: <609749@nixpkgs.nixlore.dev>
References: <609749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609749#issuecomment-8298261687
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609749 --tests`
Commit: `71973d5314f503bcb4f62ba38bdbaac31b9a1b38`

---
### `x86_64-linux`

  ✅ 1 test built:

- renovate.tests.vm-test

  ✅ 1 package built:

- renovate

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- renovate.tests.vm-test

  ✅ 1 package built:

- renovate

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- renovate.tests.vm-test

  ✅ 1 package built:

- renovate

---

renovate.tests.vm-test
<pre>    ^
  File &quot;/nix/store/ifr99v9pc11y1zi8i6p9asvrybcmv1v7-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 497, in systemctl
    return self.execute(self._systemctl_command(q, user))
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ifr99v9pc11y1zi8i6p9asvrybcmv1v7-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 996, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/ifr99v9pc11y1zi8i6p9asvrybcmv1v7-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1285, in _execute
    self.connect()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/ifr99v9pc11y1zi8i6p9asvrybcmv1v7-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1422, in connect
    raise RuntimeError(&quot;Shell did not start in time&quot;)
RuntimeError: Shell did not start in time</pre>

---

renovate.tests.vm-test
<pre>[43.13s] machine: (finished: waiting for TCP port 3000 on localhost, in 0.09 seconds)
[43.13s] machine: must succeed: cd /var/lib/forgejo &amp;&amp; sudo --user=forgejo FORGEJO_WORK_DIR=/var/lib/forgejo FORGEJO_CUSTOM=/var/lib/forgejo/custom forgejo admin user generate-access-token --raw --username meow --scopes all | tr -d &#x27;
&#x27;
machine # [   38.815572] sudo[1098]:     root : TTY=hvc0 ; PWD=/var/lib/forgejo ; USER=forgejo ; ENV=FORGEJO_WORK_DIR=/var/lib/forgejo FORGEJO_CUSTOM=/var/lib/forgejo/custom ; COMMAND=/run/current-system/sw/bin/forgejo admin user generate-access-token --raw --username meow --scopes all
machine # [   38.826781] sudo[1098]: pam_unix(sudo:session): session opened for user forgejo(uid=998) by (uid=0)
machine # [   38.940184] sudo[1098]: pam_unix(sudo:session): session closed for user forgejo
[43.35s] machine: (finished: must succeed: cd /var/lib/forgejo &amp;&amp; sudo --user=forgejo FORGEJO_WORK_DIR=/var/lib/forgejo FORGEJO_CUSTOM=/var/lib/forgejo/custom forgejo admin user generate-access-token --raw --username meow --scopes all | tr -d &#x27;
&#x27;, in 0.22 seconds)
[43.35s] machine: must succeed: tea login add --name default --user meow --token &#x27;94cf34c4692f742e2e5f4d1dd022d384b3f98f47&#x27; --password meow --url http://localhost:3000
machine # bash: line 1: /run/current-system/sw/bin/tea: cannot execute binary file: Exec format error
[43.40s] machine: output:
[43.40s] !!! Traceback (most recent call last):
[43.41s] !!!   File &quot;&lt;string&gt;&quot;, line 17, in &lt;module&gt;
[43.41s] !!!     machine.succeed(f&quot;tea login add --name default --user meow --token &#x27;{accessToken}&#x27; --password meow --url http://localhost:3000&quot;)
[43.41s] !!!
[43.41s] !!! RequestedAssertionFailed: command `tea login add --name default --user meow --token &#x27;94cf34c4692f742e2e5f4d1dd022d384b3f98f47&#x27; --password meow --url http://localhost:3000` failed (exit code 126)
[43.41s] cleanup
[43.41s] kill QemuMachine (pid 9741)
machine # qemu-system-aarch64: terminating on signal 15 from pid 9741 (&lt;unknown process&gt;)
[43.43s] (finished: cleanup, in 0.03 seconds)</pre>
