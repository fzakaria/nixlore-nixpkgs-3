From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitbatch: init at 2019-12-19
Date: Wed, 08 Apr 2020 02:47:36 +0000
Message-ID: <84619.r389618707@nixpkgs.nixlore.dev>
In-Reply-To: <84619@nixpkgs.nixlore.dev>
References: <84619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84619#pullrequestreview-389618707
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some dependency didn't build for sha256sum mismatch:

```
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
hash mismatch in fixed-output derivation '/nix/store/ixgq573h38zs3c01xbni3kvpm7vvm182-source':
  wanted: sha256:00wjps3yfx8q0qy0zrmmfd1ixjxi2dhkn1wfazb5qm2slav39dp2
  got:    sha256:01wjps3yfx8q0qy0zrmmfd1ixjxi2dhkn1wfazb5qm2slav39dp2
cannot build derivation '/nix/store/hchw8brb25hz3gd47k3mjl5ikzqp24xy-Boogie-unstable-2019-06-20.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2imq9q08fvjflbaci9vamcx04w0pyc2p-Dafny-2.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iwfyj488gibw9d578ln05az2m1cqxzb7-env.drv': 2 dependencies couldn't be built
[8 built (1 failed), 103 copied (926.0 MiB), 222.1 MiB DL]
error: build of '/nix/store/iwfyj488gibw9d578ln05az2m1cqxzb7-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/84619
2 package failed to build:
boogie dafny

1 package built:
gitAndTools.gitbatch

[0.0 MiB DL]
error: build log of '/nix/store/hchw8brb25hz3gd47k3mjl5ikzqp24xy-Boogie-unstable-2019-06-20.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/2imq9q08fvjflbaci9vamcx04w0pyc2p-Dafny-2.3.0.drv' is not available
$ nix-shell /home/jflabonte/.cache/nixpkgs-review/pr-84619/shell.nix
```
