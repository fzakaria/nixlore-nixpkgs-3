From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python test driver does not handle incomplete shell syntax
Date: Sat, 09 Nov 2019 22:18:17 +0000
Message-ID: <73141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73141
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run the test driver manually and try to run a command that is not syntactically complete (notice the missing apostrophe), the driver will get stuck, not accepting any input until I interrupt it with `ctrl`-`c`. That kills the whole machine, though.
```
$ nix-build nixos/tests/installed-tests -A libxmlb.driver
[…]
$ result/bin/nixos-test-driver
starting VDE switch for network 1
>>> machine.start()                                                                                                                                                                                                
[…]
>>> machine.succeed("/nix/store/rg9iijil5hac7rr1x22p2vpqq0g3nahb-gnome-desktop-testing-2018.1/bin/gnome-desktop-testing-runner  -d '/nix/store/9gx07cq45myjcmjgmb8l137ybmskvnv7-libxmlb-0.1.13-installedTests/share")                                                                                                                                                                                                             
machine: must succeed: /nix/store/rg9iijil5hac7rr1x22p2vpqq0g3nahb-gnome-desktop-testing-2018.1/bin/gnome-desktop-testing-runner  -d '/nix/store/9gx07cq45myjcmjgmb8l137ybmskvnv7-libxmlb-0.1.13-installedTests/share
machine # sh: !EOF': event not found
^C
KeyboardInterrupt


machine # qemu-system-x86_64: terminating on signal 2

```
When I exit the console with `ctrl`-`d`, I see some additional context:
```
>>>                                                                                                                                                                                                                
Traceback (most recent call last):
  File "/nix/store/17bgxgg7m0xjpby3xyym3rkc0p8948mz-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 807, in <module>
    run_tests()
  File "/nix/store/17bgxgg7m0xjpby3xyym3rkc0p8948mz-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 751, in run_tests
    machine.execute("sync")
  File "/nix/store/17bgxgg7m0xjpby3xyym3rkc0p8948mz-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 368, in execute
    self.shell.send(out_command.encode())
BrokenPipeError: [Errno 32] Broken pipe
cleaning up
killing machine (pid 24767)
(0.00 seconds)
```
Tested on 488e6b7a239812bf5243acf7a3f3f0054229aeab.

cc @tfc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73141
