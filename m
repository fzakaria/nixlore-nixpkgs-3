From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error while building Sage
Date: Sun, 19 Nov 2017 03:33:15 +0000
Message-ID: <31714.c345489316@nixpkgs.nixlore.dev>
In-Reply-To: <31714@nixpkgs.nixlore.dev>
References: <31714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31714#issuecomment-345489316
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be the same issue: The line where the failure happens is
```
[brial-0.8.7] checking pkg-config is at least version 0.9.0... ./configure: /nix/store/iyc1xdwsik5lw3j5s76vc94bvqdq4fcg-sage-8.0/bin/pkg-config: /usr/bin/env: bad interpreter: No such file or directory
```
I think this occurs when sage uses dependencies it built itself and which have `/usr/bin/env` shebang lines hard coded. Since `patchShebangs` is only run once before the build, those are not patched.

The weird thing is that it worked for me, even in a sandbox.

As for a fix, I will try to inject a `patchShebangs` after each spkg build. `bin/sage-spkg` seems to be a good candidate for that. I am currently testing if it still builds for me with that patch, if it does I will push it (for one of you to test).
