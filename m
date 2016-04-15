From: "benthor" <benthor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.tornado fails to build
Date: Fri, 15 Apr 2016 15:57:07 +0000
Message-ID: <14634.c210519836@nixpkgs.nixlore.dev>
In-Reply-To: <14634@nixpkgs.nixlore.dev>
References: <14634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14634#issuecomment-210519836
X-GitHub-Login: benthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a very similar issue. I attempt a build via `nix-env -iA nixos.python35Packages.tornado` but it fails with
```
File "/tmp/nix-build-python3.5-tornado-4.2.1.drv-0/tornado-4.2.1/tornado/platform/kqueue.py", line 23, in <module>
    assert hasattr(select, 'kqueue'), 'kqueue not supported'
AssertionError: kqueue not supported
builder for ‘/nix/store/s32ylw2jql4fbphb1fyzlgrldmn5bmig-python3.5-tornado-4.2.1.drv’ failed with exit code 1
error: build of ‘/nix/store/s32ylw2jql4fbphb1fyzlgrldmn5bmig-python3.5-tornado-4.2.1.drv’ failed
```
A bit of googling reveals that `kqueue` is a BSD system call. Linux uses `epoll` instead. Maybe the build system has a messed-up OS check somewhere?
