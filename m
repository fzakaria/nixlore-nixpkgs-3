From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Tue, 20 Oct 2020 23:25:40 +0000
Message-ID: <85810.c713195866@nixpkgs.nixlore.dev>
In-Reply-To: <85810@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#issuecomment-713195866
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`manticore` is a symbolic executor and does some heavy processing. It's hard to pick specific tests to disable as there are many taking substantial amount of time:
```
========================== slowest 20 test durations ===========================
121.02s call     tests/native/test_memory.py::MemoryTest::testmprotectFailSymbReading
37.98s call     tests/other/test_smtlibv2.py::ExpressionTestYices::test_ConstraintsForking
37.36s call     tests/other/test_smtlibv2.py::ExpressionTest::test_ConstraintsForking
36.98s call     tests/other/test_smtlibv2.py::ExpressionTestCVC4::test_ConstraintsForking
33.00s call     tests/native/test_resume.py::TestResume::test_resume
30.64s call     tests/native/test_models.py::StrcpyTest::test_symbolic
29.34s call     tests/native/test_syscalls.py::test_symbolic_syscall_arg
27.03s call     tests/native/test_state.py::StateMergeTest::test_state_merging
24.15s call     tests/native/test_unicorn_concrete.py::ManticornTest::test_register_comparison
24.04s call     tests/native/test_integration_native.py::NativeIntegrationTest::test_decree
21.91s call     tests/native/test_unicorn_concrete.py::ManticornTest::test_integration_basic_stdout
20.59s call     tests/native/test_integration_native.py::NativeIntegrationTest::test_arguments_assertions_armv7
18.64s call     tests/native/test_integration_native.py::NativeIntegrationTest::test_fclose_linux_amd64
13.41s call     tests/native/test_integration_native.py::NativeIntegrationTest::test_fileio_linux_amd64
12.31s call     tests/native/test_integration_native.py::NativeIntegrationTest::test_arguments_assertions_amd64
9.41s call     tests/native/test_integration_native.py::NativeIntegrationTest::test_ioctl_bogus
9.20s call     tests/native/test_integration_native.py::NativeIntegrationTest::test_ioctl_socket
8.31s call     tests/native/test_integration_native.py::NativeIntegrationTest::test_brk_regression
7.49s call     tests/native/test_integration_native.py::NativeIntegrationTest::test_logger_verbosity
7.33s call     tests/native/test_integration_native.py::NativeIntegrationTest::test_basic_arm
= 9886 passed, 63 skipped, 3 deselected, 2 xfailed, 3 warnings in 733.30s (0:12:13) =
```
