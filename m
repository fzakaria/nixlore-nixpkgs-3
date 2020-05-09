From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: re-enable networking tests
Date: Sat, 09 May 2020 10:04:40 +0000
Message-ID: <86486.c626141491@nixpkgs.nixlore.dev>
In-Reply-To: <86486@nixpkgs.nixlore.dev>
References: <86486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86486#issuecomment-626141491
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm, this still fails:
```
Fatal Python error: could not acquire lock for <_io.BufferedWriter name='<stderr>'> at interpreter shutdown, possibly due to daemon threads
Thread 0x0000fffff52101e0 (most recent call first):
  File "/nix/store/kb785q5ry1s7s9fcvxyba1c6c52w0zha-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 93 in eprint
  File "/nix/store/kb785q5ry1s7s9fcvxyba1c6c52w0zha-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 748 in process_serial_output
Thread 0x0000fffff5a111e0 (most recent call first):
  File "/nix/store/kb785q5ry1s7s9fcvxyba1c6c52w0zha-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 93 in eprint
  File "/nix/store/kb785q5ry1s7s9fcvxyba1c6c52w0zha-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 748 in process_serial_output
Thread 0x0000fffff62121e0 (most recent call first):
  File "/nix/store/kb785q5ry1s7s9fcvxyba1c6c52w0zha-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 93 in eprint
  File "/nix/store/kb785q5ry1s7s9fcvxyba1c6c52w0zha-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 748 in process_serial_output
Current thread 0x0000fffff7ff5780 (most recent call first):
/nix/store/yaw7vxl73i6ii08yqid69mli216b9p28-stdenv-linux/setup: line 1271:     6 Aborted                 (core dumped) LOGFILE=/dev/null tests='exec(os.environ["testScript"])' /nix/store/xmi7nwsf3fidj6pqhkpfnd8bvjrlbskn-nixos-test-driver-Privacy-Networking-Networkd/bin/nixos-test-driver
builder for '/nix/store/vyz7ylzi3iqwmphlzv9nfchax35dlr8f-vm-test-run-Privacy-Networking-Scripted.drv' failed with exit code 134
```
