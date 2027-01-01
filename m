From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python314Packages.mobly: build hangs on aarch64-linux
Date: Fri, 01 Jan 2027 17:19:35 +0000
Message-ID: <610226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610226
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

The package build hangs on aarch64-linux. This package is a dependency of matter-python-client which is needed by home-assistant.

This also fails on Hydra: https://hydra.nixos.org/log/y3y2accklx6ddmkxz7k7d8z7x13zkgbl-python3.14-mobly-1.13.1.drv

### Steps to reproduce

`nix build github:NixOS/nixpkgs/nixos-26.11#legacyPackages.aarch64-linux.python314Packages.mobly`

### Minimal reproducer
```nix
nix-build -E 'let nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/32495c760d5d963a175b0048d9447612acc3574f.tar.gz"; pkgs = import nixpkgs { config = {}; overlays = []; system = "aarch64-linux" }; in pkgs.python314Packages.mobly'
```
### Expected behaviour

Builds without issue.

### Screenshots

_No response_

### Relevant log output
```console
tests/mobly/controllers/android_device_lib/snippet_client_v2_test.py [ 58%]
```
### Additional context

A backtrace when it hangs show a reentrance when deleting object.
```
python3.14-mobly>   File "/build/source/mobly/controllers/android_device_lib/adb.py", line 450 in forward
python3.14-mobly>   File "/build/source/mobly/controllers/android_device_lib/adb.py", line 135 in list_occupied_adb_ports
python3.14-mobly>   File "/build/source/mobly/controllers/android_device_lib/snippet_client_v2.py", line 747 in _stop_port_forwarding
python3.14-mobly>   File "/build/source/mobly/controllers/android_device_lib/snippet_client_v2.py", line 736 in close_connection
python3.14-mobly>   File "/build/source/mobly/snippet/client_base.py", line 94 in __del__
python3.14-mobly>   File "/nix/store/2gcz0lz4wihshjixr9lhsv0y55qmqc4z-python3-3.14.11/lib/python3.14/contextlib.py", line 552 in _push_exit_callback
python3.14-mobly>   File "/nix/store/2gcz0lz4wihshjixr9lhsv0y55qmqc4z-python3-3.14.11/lib/python3.14/contextlib.py", line 544 in callback
python3.14-mobly>   File "/nix/store/2gcz0lz4wihshjixr9lhsv0y55qmqc4z-python3-3.14.11/lib/python3.14/subprocess.py", line 1318 in _close_pipe_fds
python3.14-mobly>   File "/nix/store/2gcz0lz4wihshjixr9lhsv0y55qmqc4z-python3-3.14.11/lib/python3.14/subprocess.py", line 1935 in _execute_child
python3.14-mobly>   File "/nix/store/2gcz0lz4wihshjixr9lhsv0y55qmqc4z-python3-3.14.11/lib/python3.14/subprocess.py", line 1039 in __init__
python3.14-mobly>   File "/build/source/mobly/utils.py", line 469 in run_command
python3.14-mobly>   File "/build/source/mobly/controllers/android_device_lib/adb.py", line 196 in _exec_cmd
python3.14-mobly>   File "/build/source/mobly/controllers/android_device_lib/adb.py", line 303 in _exec_adb_cmd
python3.14-mobly>   File "/build/source/mobly/controllers/android_device_lib/adb.py", line 451 in forward
python3.14-mobly>   File "/build/source/mobly/controllers/android_device_lib/adb.py", line 135 in list_occupied_adb_ports
python3.14-mobly>   File "/build/source/mobly/controllers/android_device_lib/snippet_client_v2.py", line 747 in _stop_port_forwarding
python3.14-mobly>   File "/build/source/mobly/controllers/android_device_lib/snippet_client_v2.py", line 736 in close_connection
python3.14-mobly>   File "/build/source/mobly/snippet/client_base.py", line 94 in __del__
python3.14-mobly>   File "/nix/store/hm2iqs3x4rbv3dnlrcl2wi3vmnr4610h-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unittest.py", line 259 in teardown
python3.14-mobly>   File "/nix/store/hm2iqs3x4rbv3dnlrcl2wi3vmnr4610h-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/runner.py", line 568 in teardown_exact
python3.14-mobly>   File "/nix/store/hm2iqs3x4rbv3dnlrcl2wi3vmnr4610h-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/runner.py", line 199 in pytest_runtest_teardown
python3.14-mobly>   File "/nix/store/2fr7si31kqh91wrnz2nixmciqmxn2yhy-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_execution.py", line 147 in _multicall
python3.14-mobly>   File "/nix/store/2fr7si31kqh91wrnz2nixmciqmxn2yhy-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py", line 183 in _hookexec
python3.14-mobly>   File "/nix/store/2fr7si31kqh91wrnz2nixmciqmxn2yhy-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py", line 197 in __call__
python3.14-mobly>   File "/nix/store/hm2iqs3x4rbv3dnlrcl2wi3vmnr4610h-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/runner.py", line 250 in <lambda>
python3.14-mobly>   File "/nix/store/hm2iqs3x4rbv3dnlrcl2wi3vmnr4610h-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/runner.py", line 361 in from_call
python3.14-mobly>   File "/nix/store/hm2iqs3x4rbv3dnlrcl2wi3vmnr4610h-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/runner.py", line 249 in call_and_report
python3.14-mobly>   File "/nix/store/hm2iqs3x4rbv3dnlrcl2wi3vmnr4610h-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/runner.py", line 144 in runtestprotocol
python3.14-mobly>   File "/nix/store/hm2iqs3x4rbv3dnlrcl2wi3vmnr4610h-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/runner.py", line 118 in pytest_runtest_protocol
python3.14-mobly>   File "/nix/store/2fr7si31kqh91wrnz2nixmciqmxn2yhy-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_execution.py", line 147 in _multicall
python3.14-mobly>   File "/nix/store/2fr7si31kqh91wrnz2nixmciqmxn2yhy-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py", line 183 in _hookexec
python3.14-mobly>   File "/nix/store/2fr7si31kqh91wrnz2nixmciqmxn2yhy-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py", line 197 in __call__
python3.14-mobly>   File "/nix/store/hm2iqs3x4rbv3dnlrcl2wi3vmnr4610h-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/main.py", line 408 in pytest_runtestloop
python3.14-mobly>   File "/nix/store/2fr7si31kqh91wrnz2nixmciqmxn2yhy-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_execution.py", line 147 in _multicall
python3.14-mobly>   File "/nix/store/2fr7si31kqh91wrnz2nixmciqmxn2yhy-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py", line 183 in _hookexec
python3.14-mobly>   File "/nix/store/2fr7si31kqh91wrnz2nixmciqmxn2yhy-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py", line 197 in __call__
python3.14-mobly>   File "/nix/store/hm2iqs3x4rbv3dnlrcl2wi3vmnr4610h-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/main.py", line 384 in _main
python3.14-mobly>   File "/nix/store/hm2iqs3x4rbv3dnlrcl2wi3vmnr4610h-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/main.py", line 330 in wrap_session
python3.14-mobly>   File "/nix/store/hm2iqs3x4rbv3dnlrcl2wi3vmnr4610h-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/main.py", line 377 in pytest_cmdline_main
python3.14-mobly>   File "/nix/store/2fr7si31kqh91wrnz2nixmciqmxn2yhy-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_execution.py", line 147 in _multicall
python3.14-mobly>   File "/nix/store/2fr7si31kqh91wrnz2nixmciqmxn2yhy-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py", line 183 in _hookexec
python3.14-mobly>   File "/nix/store/2fr7si31kqh91wrnz2nixmciqmxn2yhy-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py", line 197 in __call__
python3.14-mobly>   File "/nix/store/hm2iqs3x4rbv3dnlrcl2wi3vmnr4610h-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py", line 229 in _main
python3.14-mobly>   File "/nix/store/hm2iqs3x4rbv3dnlrcl2wi3vmnr4610h-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py", line 253 in _console_main
python3.14-mobly>   File "/nix/store/hm2iqs3x4rbv3dnlrcl2wi3vmnr4610h-python3.14-pytest-9.1.1/lib/python3.14/site-packages/pytest/__main__.py", line 9 in <module>
python3.14-mobly>   File "<frozen runpy>", line 88 in _run_code
python3.14-mobly>   File "<frozen runpy>", line 203 in _run_module_as_main
```
It looks like something that is resolved in mobly 1.14, so we should just backport #606770?

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.65, NixOS, 26.11 (Zokor), 26.11.20261212.ff8c166`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/plv709pf2qpqbqbzs22ymisasyxryy4k-source`

### Notify maintainers

@mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610226
