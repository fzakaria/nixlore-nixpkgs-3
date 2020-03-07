From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.9.13 -> 0.9.14
Date: Sat, 07 Mar 2020 04:15:30 +0000
Message-ID: <81951.r370721226@nixpkgs.nixlore.dev>
In-Reply-To: <81951@nixpkgs.nixlore.dev>
References: <81951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81951#pullrequestreview-370721226
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to build it on my nixos 19.09,  it failed:

```bash
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/9xd82n19pxyll5h0pk2szsif7vip1y1i-xonsh-0.9.14.drv' failed with exit code 1; last 10 log lines:
  E           File "/build/source/xonsh/built_ins.py", line 549, in run
  E             p = self._run_binary(kwargs)
  E           File "/build/source/xonsh/built_ins.py", line 576, in _run_binary
  E             raise XonshError(e)
  E         xonsh.tools.XonshError: xonsh: subprocess mode: command not found: /usr/bin/env
  E
  E       assert False == True

  tests/test_integrations.py:93: AssertionError
  ==== 8 failed, 3833 passed, 15 skipped, 124 deselected, 14 errors in 53.78s ====
cannot build derivation '/nix/store/yl9r2km7wm36l66b6dys0svnz362jc9p-env.drv': 1 dependencies couldn't be built
[1 built (1 failed), 65 copied (312.4 MiB), 30.1 MiB DL]
error: build of '/nix/store/yl9r2km7wm36l66b6dys0svnz362jc9p-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/81951
1 package blacklisted:
tests.nixos-functions.nixos-test

1 package failed to build:
xonsh

[0.0 MiB DL]
error: build log of '/nix/store/7psn1295kwvwkc5smdgcmvpv9yxblad6-nixos-system-nixos-test.drv' is not available
```
