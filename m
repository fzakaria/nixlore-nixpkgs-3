From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python35, python36: fix reading large files on darwin
Date: Fri, 27 Apr 2018 22:44:37 +0000
Message-ID: <39627.c385112406@nixpkgs.nixlore.dev>
In-Reply-To: <39627@nixpkgs.nixlore.dev>
References: <39627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39627#issuecomment-385112406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39627&attempt_id=c023a3c8-6175-4cec-b232-1bd780525bff)

Attempted: python35, python36

Partial log (click to expand)
```
gzipping man pages under /nix/store/1c6cc0s6x6w858y4xr87m9awy2hyf9qd-python3-3.6.5/share/man/
strip is /nix/store/fzj1a9khx6wwp3zlf8lkf6kv17x1g5gb-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1c6cc0s6x6w858y4xr87m9awy2hyf9qd-python3-3.6.5/lib  /nix/store/1c6cc0s6x6w858y4xr87m9awy2hyf9qd-python3-3.6.5/bin
patching script interpreter paths in /nix/store/1c6cc0s6x6w858y4xr87m9awy2hyf9qd-python3-3.6.5
/nix/store/1c6cc0s6x6w858y4xr87m9awy2hyf9qd-python3-3.6.5/bin/python3.6m-config: interpreter directive changed from "/bin/sh" to "/nix/store/p98ljrcxnx6kskkb3z5nfraqyayb01rx-bash-4.4-p19/bin/sh"
/nix/store/1c6cc0s6x6w858y4xr87m9awy2hyf9qd-python3-3.6.5/lib/python3.6/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/p98ljrcxnx6kskkb3z5nfraqyayb01rx-bash-4.4-p19/bin/sh"
/nix/store/1c6cc0s6x6w858y4xr87m9awy2hyf9qd-python3-3.6.5/lib/python3.6/config-3.6m-x86_64-linux-gnu/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/p98ljrcxnx6kskkb3z5nfraqyayb01rx-bash-4.4-p19/bin/sh"
/nix/store/1c6cc0s6x6w858y4xr87m9awy2hyf9qd-python3-3.6.5/lib/python3.6/config-3.6m-x86_64-linux-gnu/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/p98ljrcxnx6kskkb3z5nfraqyayb01rx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/1c6cc0s6x6w858y4xr87m9awy2hyf9qd-python3-3.6.5...
wrong ELF type
```
