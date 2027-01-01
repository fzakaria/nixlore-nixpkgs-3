From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.litex, python3Packages.litedram: init at 2026.08
Date: Fri, 01 Jan 2027 10:33:12 +0000
Message-ID: <590718.c8279012825@nixpkgs.nixlore.dev>
In-Reply-To: <590718@nixpkgs.nixlore.dev>
References: <590718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590718#issuecomment-8279012825
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590718`
Commit: `0bbe56afe29f871a2461adfba761a7b9cc8bb0c6`

---
### `x86_64-linux`

  ✅ 4 packages built:

- python314Packages.litex
- python314Packages.litedram
- python315Packages.litex
- python315Packages.litedram

---
### `aarch64-linux`

  ✅ 4 packages built:

- python314Packages.litedram
- python314Packages.litex
- python315Packages.litedram
- python315Packages.litex

---
### `aarch64-darwin`

  ❌ 4 packages failed to build:

- python314Packages.litex
- python314Packages.litedram
- python315Packages.litex
- python315Packages.litedram

---

python314Packages.litex
<pre>
test/build/test_build_bundle.py::TestBuildBundle::test_bundle_archives_roots_and_sidecar_manifest
test/build/test_build_bundle.py::TestBuildBundle::test_bundle_records_directory_inputs_for_replay_mapping
test/build/test_build_bundle.py::TestBuildBundle::test_bundle_records_standalone_files_and_roles
test/build/test_build_bundle.py::TestBuildBundle::test_bundle_utility_replays_command_from_archive
test/build/test_build_bundle.py::TestBuildBundle::test_bundle_utility_replays_pythonpath_roots
test/build/test_build_bundle.py::TestBuildBundle::test_bundle_utility_replays_standalone_command_file
test/soc/test_builder.py::TestBuilderBuild::test_build_writes_input_bundle_with_resolved_sources
  /nix/var/nix/builds/nix-79949-1480487087/source/litex/build/bundle.py:413: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    info.mtime = int(datetime.datetime.utcnow().timestamp())

test/interconnect/test_axi.py: 57896 warnings
test/interconnect/test_wishbone_cache.py: 4196 warnings
  /nix/store/8i5rj63as452xf4j4rngymr6flj8gm9d-python3.14-migen-0.10.0/lib/python3.14/site-packages/migen/sim/core.py:140: DeprecationWarning: Bitwise inversion &#x27;~&#x27; on bool is deprecated and will be removed in Python 3.16. This returns the bitwise inversion of the underlying int object and is usually not what you expect from negating a bool. Use the &#x27;not&#x27; operator for boolean negation or ~int(x) if you really want the bitwise inversion of the underlying int.
    if op == &quot;~&quot;: return ~a

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/build/test_gowin_toolchain.py::TestGowinToolchain::test_apicula_rejects_gw5 - PermissionError: [Errno 13] Permission denied: &#x27;top.v&#x27;
= 1 failed, 1349 passed, 5 skipped, 10 deselected, 62106 warnings in 203.28s (0:03:23) =</pre>

python315Packages.litex
<pre>
test/build/test_build_bundle.py::TestBuildBundle::test_bundle_archives_roots_and_sidecar_manifest
test/build/test_build_bundle.py::TestBuildBundle::test_bundle_records_directory_inputs_for_replay_mapping
test/build/test_build_bundle.py::TestBuildBundle::test_bundle_records_standalone_files_and_roles
test/build/test_build_bundle.py::TestBuildBundle::test_bundle_utility_replays_command_from_archive
test/build/test_build_bundle.py::TestBuildBundle::test_bundle_utility_replays_pythonpath_roots
test/build/test_build_bundle.py::TestBuildBundle::test_bundle_utility_replays_standalone_command_file
test/soc/test_builder.py::TestBuilderBuild::test_build_writes_input_bundle_with_resolved_sources
  /nix/var/nix/builds/nix-83002-905151808/source/litex/build/bundle.py:413: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    info.mtime = int(datetime.datetime.utcnow().timestamp())

test/interconnect/test_axi.py: 57896 warnings
test/interconnect/test_wishbone_cache.py: 4196 warnings
  /nix/store/zb958cdxvywgdjxhy38jppcps2mcnfiv-python3.15-migen-0.10.0/lib/python3.15/site-packages/migen/sim/core.py:140: DeprecationWarning: Bitwise inversion &#x27;~&#x27; on bool is deprecated and will be removed in Python 3.16. This returns the bitwise inversion of the underlying int object and is usually not what you expect from negating a bool. Use the &#x27;not&#x27; operator for boolean negation or ~int(x) if you really want the bitwise inversion of the underlying int.
    if op == &quot;~&quot;: return ~a

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/build/test_gowin_toolchain.py::TestGowinToolchain::test_apicula_rejects_gw5 - PermissionError: [Errno 13] Permission denied: &#x27;top.v&#x27;
= 1 failed, 1349 passed, 5 skipped, 10 deselected, 62106 warnings in 187.92s (0:03:07) =</pre>
