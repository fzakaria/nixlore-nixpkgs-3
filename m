From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncstorage-rs: 0.25.2 -> 0.26.0
Date: Tue, 29 Dec 2026 14:01:35 +0000
Message-ID: <608503.c8187993606@nixpkgs.nixlore.dev>
In-Reply-To: <608503@nixpkgs.nixlore.dev>
References: <608503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608503#issuecomment-8187993606
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608503 --tests`
Commit: `e1ecd6f2f3b4a7e854e7de504551fd47164b2dfa`

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- syncstorage-rs.tests.firefox-syncserver (syncstorage-rs-mysql.tests.firefox-syncserver)
- syncstorage-rs-pgsql.tests.firefox-syncserver

  ✅ 2 packages built:

- syncstorage-rs (syncstorage-rs-mysql)
- syncstorage-rs-pgsql

---

syncstorage-rs.tests.firefox-syncserver
<pre>  File &quot;/nix/store/a4fasx8faihwx1cfi44qx4ifnryzwr5w-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/__init__.py&quot;, line 173, in main
    with Driver(
         ~~~~~~^
        config=config,
        ^^^^^^^^^^^^^^
    ...&lt;4 lines&gt;...
        interactive=bool(args.interactive),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ) as driver:
    ^
  File &quot;/nix/store/a4fasx8faihwx1cfi44qx4ifnryzwr5w-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 239, in __enter__
    self._init_nspawn_environment()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/a4fasx8faihwx1cfi44qx4ifnryzwr5w-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 275, in _init_nspawn_environment
    subprocess.run([&quot;ln&quot;, &quot;-s&quot;, &quot;/run&quot;, &quot;/var/run&quot;], check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11/lib/python3.14/subprocess.py&quot;, line 578, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;ln&#x27;, &#x27;-s&#x27;, &#x27;/run&#x27;, &#x27;/var/run&#x27;]&#x27; returned non-zero exit status 1.</pre>
