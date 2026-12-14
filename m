From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] teamviewer: update, fix teamviewerd startup
Date: Mon, 14 Dec 2026 19:52:54 +0000
Message-ID: <602438.c7711910918@nixpkgs.nixlore.dev>
In-Reply-To: <602438@nixpkgs.nixlore.dev>
References: <602438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602438#issuecomment-7711910918
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixos-test-driver-teamviewer> building '/nix/store/2yhx1w8c8ay9b41dv60h6sa4wracnkbx-nixos-test-driver-teamviewer.drv'
nixos-test-driver-teamviewer> Running type check (enable/disable: config.skipTypeCheck)
nixos-test-driver-teamviewer> See https://nixos.org/manual/nixos/stable/#test-opt-skipTypeCheck
                              error[invalid-argument-type]: Argument to bound method `BaseMachine.wait_for_unit` is incorrect
nixos-test-driver-teamviewer>    --> testScriptWithTypes:144:46
nixos-test-driver-teamviewer>     |
nixos-test-driver-teamviewer> 144 | machine.wait_for_unit("teamviewerd.service", timeout=timeout)
nixos-test-driver-teamviewer>     |                                              ^^^^^^^^^^^^^^^ Expected `int`, found `timedelta`
nixos-test-driver-teamviewer>     |
nixos-test-driver-teamviewer> info: Method defined here
nixos-test-driver-teamviewer>    --> /nix/store/5pgv42akcki7qxjy6qvsbv5hbbnxkf02-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py:331:9
nixos-test-driver-teamviewer>     |
nixos-test-driver-teamviewer> 331 |     def wait_for_unit(
nixos-test-driver-teamviewer>     |         ^^^^^^^^^^^^^
nixos-test-driver-teamviewer> 332 |         self, unit: str, user: str | None = None, timeout: int = 900
nixos-test-driver-teamviewer>     |                                                   ------------------ Parameter declared here
nixos-test-driver-teamviewer>     |
nixos-test-driver-teamviewer>
nixos-test-driver-teamviewer> error[invalid-argument-type]: Argument to bound method `BaseMachine.wait_until_succeeds` is incorrect
nixos-test-driver-teamviewer>    --> testScriptWithTypes:145:52
nixos-test-driver-teamviewer>     |
nixos-test-driver-teamviewer> 145 | old_owner = machine.wait_until_succeeds(get_owner, timeout=timeout).strip()
nixos-test-driver-teamviewer>     |                                                    ^^^^^^^^^^^^^^^ Expected `int`, found `timedelta`
nixos-test-driver-teamviewer>     |
nixos-test-driver-teamviewer> info: Method defined here
nixos-test-driver-teamviewer>    --> /nix/store/5pgv42akcki7qxjy6qvsbv5hbbnxkf02-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py:469:9
nixos-test-driver-teamviewer>     |
nixos-test-driver-teamviewer> 469 |     def wait_until_succeeds(self, command: str, timeout: int = 900) -> str:
nixos-test-driver-teamviewer>     |         ^^^^^^^^^^^^^^^^^^^                     ------------------ Parameter declared here
nixos-test-driver-teamviewer>     |
nixos-test-driver-teamviewer>
nixos-test-driver-teamviewer> error[invalid-argument-type]: Argument to bound method `BaseMachine.wait_for_unit` is incorrect
nixos-test-driver-teamviewer>    --> testScriptWithTypes:148:46
nixos-test-driver-teamviewer>     |
nixos-test-driver-teamviewer> 148 | machine.wait_for_unit("teamviewerd.service", timeout=timeout)
nixos-test-driver-teamviewer>     |                                              ^^^^^^^^^^^^^^^ Expected `int`, found `timedelta`
nixos-test-driver-teamviewer>     |
nixos-test-driver-teamviewer> info: Method defined here
nixos-test-driver-teamviewer>    --> /nix/store/5pgv42akcki7qxjy6qvsbv5hbbnxkf02-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py:331:9
nixos-test-driver-teamviewer>     |
nixos-test-driver-teamviewer> 331 |     def wait_for_unit(
nixos-test-driver-teamviewer>     |         ^^^^^^^^^^^^^
nixos-test-driver-teamviewer> 332 |         self, unit: str, user: str | None = None, timeout: int = 900
nixos-test-driver-teamviewer>     |                                                   ------------------ Parameter declared here
nixos-test-driver-teamviewer>     |
nixos-test-driver-teamviewer>
nixos-test-driver-teamviewer> error[invalid-argument-type]: Argument to bound method `BaseMachine.wait_until_succeeds` is incorrect
nixos-test-driver-teamviewer>    --> testScriptWithTypes:149:52
nixos-test-driver-teamviewer>     |
nixos-test-driver-teamviewer> 149 | new_owner = machine.wait_until_succeeds(get_owner, timeout=timeout).strip()
nixos-test-driver-teamviewer>     |                                                    ^^^^^^^^^^^^^^^ Expected `int`, found `timedelta`
nixos-test-driver-teamviewer>     |
nixos-test-driver-teamviewer> info: Method defined here
nixos-test-driver-teamviewer>    --> /nix/store/5pgv42akcki7qxjy6qvsbv5hbbnxkf02-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py:469:9
nixos-test-driver-teamviewer>     |
nixos-test-driver-teamviewer> 469 |     def wait_until_succeeds(self, command: str, timeout: int = 900) -> str:
nixos-test-driver-teamviewer>     |         ^^^^^^^^^^^^^^^^^^^                     ------------------ Parameter declared here
nixos-test-driver-teamviewer>     |
nixos-test-driver-teamviewer>
nixos-test-driver-teamviewer> Found 4 diagnostics
error: Cannot build '/nix/store/2yhx1w8c8ay9b41dv60h6sa4wracnkbx-nixos-test-driver-teamviewer.drv'.
```
