From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests: port some tests to python (loki, grafana, pgjwt, initrd-ssh, exporters)
Date: Wed, 06 Nov 2019 16:18:41 +0000
Message-ID: <72904.c550384671@nixpkgs.nixlore.dev>
In-Reply-To: <72904@nixpkgs.nixlore.dev>
References: <72904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72904#issuecomment-550384671
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the test driver for grafana failed on x86_64:
```
Fatal Python error: could not acquire lock for <_io.BufferedWriter name='<stderr>'> at interpreter shutdown, possibly due to daemon threads

Thread 0x00007ffff5ac1700 (most recent call first):
  File "/nix/store/a1x3rkfv5af5wpsinwy6bnhwqgdiry4b-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 85 in eprint
  File "/nix/store/a1x3rkfv5af5wpsinwy6bnhwqgdiry4b-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 601 in process_serial_output
Thread 0x00007ffff62c2700 (most recent call first):
  File "/nix/store/a1x3rkfv5af5wpsinwy6bnhwqgdiry4b-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 85 in eprint
  File "/nix/store/a1x3rkfv5af5wpsinwy6bnhwqgdiry4b-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 601 in process_serial_output
Current thread 0x00007ffff7650b80 (most recent call first):
/nix/store/kirg08m7yzlp226q7ki61q9j5zjf1x9p-stdenv-linux/setup: line 1293:     6 Aborted                 LOGFILE=$out/log.xml tests='exec(os.environ["testScript"])' /nix/store/i8r4vhyp3c1mn3rgjgzghfmwdmd8y40f-nixos-test-driver-grafana/bin/nixos-test-driver
builder for '/nix/store/s0z4b92i2665czxl4mqq10g9ws4ddi8c-vm-test-run-grafana.drv' failed with exit code 134
```
@GrahamcOfBorg test grafana
