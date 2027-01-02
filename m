From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modular-services: add user creation/spec support, take 2
Date: Sat, 02 Jan 2027 07:56:52 +0000
Message-ID: <610475.c8302230874@nixpkgs.nixlore.dev>
In-Reply-To: <610475@nixpkgs.nixlore.dev>
References: <610475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610475#issuecomment-8302230874
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked it as draft, because I have a failure still for `holo-daemon-modular-services`.
```
[14.23s] machine: (finished: waiting for unit multi-user.target, in 12.71 seconds)
[14.23s] machine: waiting for unit holo-daemon.service
[14.27s] machine: (finished: waiting for unit holo-daemon.service, in 0.04 seconds)
[14.27s] machine: must succeed: holo-cli -V
[14.29s] machine: (finished: must succeed: holo-cli -V, in 0.02 seconds)
[14.29s] machine: waiting for TCP port 50051 on localhost
machine # Connection to localhost (::1) 50051 port [tcp/*] succeeded!
[14.33s] machine: (finished: waiting for TCP port 50051 on localhost, in 0.04 seconds)
[14.33s] machine: must succeed: holo-cli -c 'show running format json'
[14.71s] machine: (finished: must succeed: holo-cli -c 'show running format json', in 0.38 seconds)
??? Warning (UserWarning): send_chars(): passing a bare int/float as a duration is deprecated. Use datetime.timedelta instead. 
    File "/nix/store/b169qqli4yv3898vhhdpky0s9050wszh-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/duration.py", line 61
[14.72s] machine: sending keys 'holo-cli\n'
??? Warning (UserWarning): send_key(): passing a bare int/float as a duration is deprecated. Use datetime.timedelta instead. 
    File "/nix/store/b169qqli4yv3898vhhdpky0s9050wszh-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/duration.py", line 61
[24.26s] machine: (finished: sending keys 'holo-cli\n', in 9.54 seconds)
[29.33s] machine: sending keys 'configure\n'
[40.06s] machine: (finished: sending keys 'configure\n', in 10.73 seconds)
[40.07s] machine: sending keys 'routing control-plane-protocols control-plane-protocol ietf-ospf:ospfv3 main\n'
[122.22s] machine: (finished: sending keys 'routing control-plane-protocols control-plane-protocol ietf-ospf:ospfv3 main\n', in 82.15 seconds)
[122.22s] machine: sending keys 'ospf preference inter-area 50\n'
[154.47s] machine: (finished: sending keys 'ospf preference inter-area 50\n', in 32.25 seconds)
[154.47s] machine: sending keys 'show changes\n'
[168.42s] machine: (finished: sending keys 'show changes\n', in 13.96 seconds)
[168.42s] machine: sending keys 'commit\n'
[175.95s] machine: (finished: sending keys 'commit\n', in 7.53 seconds)
[175.95s] machine: sending keys 'exit\n'
[181.26s] machine: (finished: sending keys 'exit\n', in 5.31 seconds)
[181.26s] machine: must succeed: test "$(holo-cli -c 'show running format json')" != "{}"
[181.69s] machine: output:
[181.70s] !!! Traceback (most recent call last):
[181.70s] !!!   File "<string>", line 34, in <module>
[181.70s] !!!     machine.succeed("test \"$(holo-cli -c 'show running format json')\" != \"{}\"");
[181.70s] !!!
[181.70s] !!! RequestedAssertionFailed: command `test "$(holo-cli -c 'show running format json')" != "{}"` failed (exit code 1)
[181.70s] cleanup
[181.70s] kill QemuMachine (pid 45944)
machine # qemu-system-aarch64: terminating on signal 15 from pid 45925 (<unknown process>)
[181.72s] (finished: cleanup, in 0.02 seconds)
```
I am not sure if others can reproduce this error.
