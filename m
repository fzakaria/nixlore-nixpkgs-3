From: "s9gf4ult" <s9gf4ult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu driver failed to initialize
Date: Mon, 17 Dec 2018 20:22:46 +0000
Message-ID: <52430.c447985613@nixpkgs.nixlore.dev>
In-Reply-To: <52430@nixpkgs.nixlore.dev>
References: <52430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52430#issuecomment-447985613
X-GitHub-Login: s9gf4ult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz I bisected nixpkgs and found the first bad commit which is
```
99315692f699d89719dbc0fe8c0fc6f991e4843a is the first bad commit
commit 99315692f699d89719dbc0fe8c0fc6f991e4843a
Author: Tim Steinbach <tim@nequissimus.com>
Date:   Thu Dec 13 06:58:07 2018 -0500

    linux: 4.14.87 -> 4.14.88

    (cherry picked from commit f335fa6d74cf6ec7ace4d2fe7ef28e030126064e)

:040000 040000 603e84d9234cfb7bce102a4d33934d7bc564c947 3d9c8aed7a1dd5cf3b7902bc7cd00db8bb5216e8 M      pkgs
```
As you expected it is the kernel issue.
