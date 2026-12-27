From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.filelock: fix riscv64-linux build
Date: Sun, 27 Dec 2026 13:00:18 +0000
Message-ID: <608037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608037
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227130018.IJbB7D0-kNkhnjgQlIjhCI01PxVcxyxI93D_nmW6GME@z>

Fix :
```
error: Cannot build '/nix/store/l3bxdyvnhb8iyzv6w00ni6gdpmxf681w-python3.14-filelock-4.3.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/21x2lbil0zhrwabpbislj8c7xmwgbmnv-python3.14-filelock-4.3.3
         /nix/store/rkcsxbxqnxlyw78y159hdk0zyx5nx6sl-python3.14-filelock-4.3.3-dist
       Last 25 log lines:
       >     with self._transition_admission(wait):
       >   File "/nix/store/21x2lbil0zhrwabpbislj8c7xmwgbmnv-python3.14-filelock-4.3.3/lib/python3.14/site-packages/filelock/_core/_acquire.py", line 106, in _acquire_level
       >     self._raise_if_voided()
       >   File "/nix/store/21x2lbil0zhrwabpbislj8c7xmwgbmnv-python3.14-filelock-4.3.3/lib/python3.14/site-packages/filelock/_core/_acquire.py", line 163, in _poll_until_acquired
       >     return
       >   File "/nix/store/21x2lbil0zhrwabpbislj8c7xmwgbmnv-python3.14-filelock-4.3.3/lib/python3.14/site-packages/filelock/_core/_acquire.py", line 202, in _acquire_with_fork_tracking
       >     self._invoke_on_acquired()
       >   File "/nix/store/21x2lbil0zhrwabpbislj8c7xmwgbmnv-python3.14-filelock-4.3.3/lib/python3.14/site-packages/filelock/_soft/_exclusive/_publication.py", line 54, in _acquire
       >     self._mark_descriptor_owned(fd, identity)
       >   File "/nix/store/21x2lbil0zhrwabpbislj8c7xmwgbmnv-python3.14-filelock-4.3.3/lib/python3.14/site-packages/filelock/_soft/_exclusive/_publication.py", line 156, in _write_lock_info
       >     write_all(fd, info.encode())
       >   File "/nix/store/21x2lbil0zhrwabpbislj8c7xmwgbmnv-python3.14-filelock-4.3.3/lib/python3.14/site-packages/filelock/_identity/_process.py", line 153, in process_start_token
       >     return _read_start_token(pid) if _proc_numbers_tasks_as_here() and _starttime_unshifted() else None
       >   File "/nix/store/21x2lbil0zhrwabpbislj8c7xmwgbmnv-python3.14-filelock-4.3.3/lib/python3.14/site-packages/filelock/_identity/_process.py", line 166, in _proc_numbers_tasks_as_here
       >     return all(
       >   File "/nix/store/la0fwbpi3p565z2s8d8kr3926pfygzpw-python3-3.14.11/lib/python3.14/pathlib/__init__.py", line 777, in read_bytes
       >     with self.open(mode='rb', buffering=0) as f:
       >   File "/nix/store/la0fwbpi3p565z2s8d8kr3926pfygzpw-python3-3.14.11/lib/python3.14/pathlib/__init__.py", line 771, in open
       >     return io.open(self, mode, buffering, encoding, errors, newline)
       > +++++++++++++++++++++++++++++++++++ Timeout ++++++++++++++++++++++++++++++++++++
       > =========================== short test summary info ============================
       > FAILED tests/core/test_threading.py::test_threaded_shared_lock_obj[SoftFileLock] - Failed: Timeout (>60.0s) from pytest-timeout.
       > FAILED tests/core/test_threading.py::test_threaded_lock_different_lock_obj[FileLock] - Failed: Timeout (>60.0s) from pytest-timeout.
       > FAILED tests/core/test_threading.py::test_threaded_lock_different_lock_obj[SoftFileLock] - Failed: Timeout (>60.0s) from pytest-timeout.
       > ==== 3 failed, 3497 passed, 231 skipped, 1 deselected in 1705.42s (0:28:25) ====
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] riscv64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608037
base-commit: 4810bffb9c1511f873ad401ffa60f96fd567b3bc
