From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-userenv: possibly map all UIDs?
Date: Tue, 20 Oct 2015 21:16:55 +0000
Message-ID: <10496.c149706050@nixpkgs.nixlore.dev>
In-Reply-To: <10496@nixpkgs.nixlore.dev>
References: <10496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10496#issuecomment-149706050
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar: Same here, I didn't expect a real syscall.

However, have a look at this run, outside any form of chroot / namespace environment:
```
$ strace -f fakeroot -- chown -R 0:0 test-file |& grep chown
execve("/home/bfo/.nix-profile/bin/fakeroot", ["fakeroot", "--", "chown", "-R", "0:0", "test-file"], [/* 88 vars */]) = 0
[pid 24543] execve("/nix/store/jf9d3aj4fi0rcvy8rjbwpaynzffbacbp-util-linux-2.26.2/bin/getopt", ["/nix/store/jf9d3aj4fi0rcvy8rjbwp"..., "l:f:i:s:ub:vh", "--", "chown", "-R", "0:0", "test-file"], [/* 88 vars */]) = 0
[pid 24543] write(1, " -- chown -R 0:0 test-file\n", 27 <unfinished ...>
[pid 24541] <... read resumed> " -- chown -R 0:0 test-file\n", 128) = 27
[pid 24541] stat("/nix/store/vskixqm70apvvhpzizxyqq369lmfpv3b-glib-2.44.1/bin/chown",  <unfinished ...>
[pid 24541] stat("/home/bfo/bin/chown",  <unfinished ...>
[pid 24541] stat("/var/setuid-wrappers/chown",  <unfinished ...>
[pid 24541] stat("/home/bfo/.nix-profile/bin/chown",  <unfinished ...>
[pid 24541] stat("/home/bfo/.nix-profile/sbin/chown", 0x7ffcaa4afa30) = -1 ENOENT (No such file or directory)
[pid 24541] stat("/home/bfo/.nix-profile/lib/kde4/libexec/chown",  <unfinished ...>
[pid 24541] stat("/nix/var/nix/profiles/default/bin/chown",  <unfinished ...>
[pid 24541] stat("/nix/var/nix/profiles/default/sbin/chown",  <unfinished ...>
[pid 24541] stat("/nix/var/nix/profiles/default/lib/kde4/libexec/chown",  <unfinished ...>
[pid 24541] stat("/run/current-system/sw/bin/chown",  <unfinished ...>
[pid 24541] stat("/run/current-system/sw/bin/chown",  <unfinished ...>
[pid 24541] access("/run/current-system/sw/bin/chown", X_OK <unfinished ...>
[pid 24541] stat("/run/current-system/sw/bin/chown",  <unfinished ...>
[pid 24541] access("/run/current-system/sw/bin/chown", R_OK <unfinished ...>
[pid 24541] stat("/run/current-system/sw/bin/chown",  <unfinished ...>
[pid 24541] stat("/run/current-system/sw/bin/chown",  <unfinished ...>
[pid 24541] access("/run/current-system/sw/bin/chown", X_OK <unfinished ...>
[pid 24541] stat("/run/current-system/sw/bin/chown",  <unfinished ...>
[pid 24541] access("/run/current-system/sw/bin/chown", R_OK <unfinished ...>
[pid 24556] execve("/run/current-system/sw/bin/chown", ["chown", "-R", "0:0", "test-file"], [/* 90 vars */] <unfinished ...>
[pid 24556] fchownat(AT_FDCWD, "test-file", 0, 0, AT_SYMLINK_NOFOLLOW) = -1 EPERM (Operation not permitted)
```
In this setup, fakeroot succeeds, even with the fchownat syscall that returns EPERM.

Looking at the PIDs above, maybe fakeroot is using the server (or client) to "test" what works or not, and then fake the call if the real call fails with insufficient permissions?

Guess I have to dig into fakeroot sources.
