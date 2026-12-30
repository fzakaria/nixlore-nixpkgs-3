From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blint: fix build on darwin
Date: Wed, 30 Dec 2026 12:05:03 +0000
Message-ID: <608792.r6559917268@nixpkgs.nixlore.dev>
In-Reply-To: <608792@nixpkgs.nixlore.dev>
References: <608792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608792#pullrequestreview-6559917268
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Package built on `aarch64-darwin`. Tests are fixed (failed before on master).

```
# master (blint 4.0.1)
$ nix-build -A blint
FAILED tests/test_binary.py::test_real_macho_disassembly_keys_are_not_double_rebased - assert []
FAILED tests/test_determinism.py::test_determinism_sdk_path_on_and_off_across_hash_seeds - subprocess.CalledProcessError
FAILED tests/test_macos_host_plugins.py::test_real_airplay_driver_is_a_platform_binary_system_plugin - FileNotFoundError: [Errno 2] No such file or directory: 'codesign'
FAILED tests/test_tbd_index.py::test_index_confirms_the_binds_dyld_reports_for_a_real_binary - subprocess.CalledProcessError: Command '['/usr/bin/dyld_info', '-imports', ...

# this PR
$ nix run nixpkgs#nixpkgs-review -- pr 608792
1 package built:
blint
======== 1987 passed, 291 skipped, 13 deselected, 12 warnings in 55.94s ========

$ ./results/blint-aarch64-darwin/bin/blint -i /bin/ls -o /tmp/blint-out
$ ls /tmp/blint-out
analysis-coverage.json  blint-output.html  ls-metadata.json  reviews.json
```

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
