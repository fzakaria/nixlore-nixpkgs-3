From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd confinement tries to create /usr directory and logs an error
Date: Sat, 06 Jul 2019 18:49:54 +0000
Message-ID: <64392.c508946627@nixpkgs.nixlore.dev>
In-Reply-To: <64392@nixpkgs.nixlore.dev>
References: <64392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64392#issuecomment-508946627
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Plot thickens. As there is a test that tests exactly this usecase: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/systemd-confinement.nix#L98~

~The test succeeds, eventhough the logs seem to suggest something is wrong.
It can't create `/usr`, but it can cat to `/usr/lib/testme/foo` ?~

_edit: I confused `/var` and `/usr`.  the `StateDirectory` stuff works.  It's just that systemd
somehow insists on trying to create `/usr` within the `RootDirectory`_
```
subtest: check if StateDirectory works
machine: must succeed: echo 6 > /teststep
machine: exit status 0
(0.00 seconds)
machine: must succeed: chroot-exec touch /tmp/canary
machine# [   12.102767] systemd[1]: Created slice system-test6.slice.
machine# [   12.105618] systemd[1]: Started Confined Test Service 6 (PID 1008/UID 0).
machine# [   12.116566] systemd[1010]: Failed to create directory at /nix/store/63i83mvgnmsnzn9b41hff624f3qc7pn6-test6--chroot/usr: Read-only file system
machine: exit status 0
(0.10 seconds)
machine: must succeed: chroot-exec "echo works > /var/lib/testme/foo"
machine# [   12.208273] systemd[1]: Started Confined Test Service 6 (PID 1025/UID 0).
machine# [   12.215631] systemd[1027]: Failed to create directory at /nix/store/63i83mvgnmsnzn9b41hff624f3qc7pn6-test6--chroot/usr: Read-only file system
machine: exit status 0
(0.09 seconds)
machine: must succeed: test "$(< /var/lib/testme/foo)" = works
machine: exit status 0
(0.00 seconds)
machine: must succeed: test ! -e /tmp/canary
machine: exit status 0
(0.00 seconds)
(0.19 seconds)

```
