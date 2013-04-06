From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Sat, 06 Apr 2013 12:00:00 +0000
Message-ID: <445.c15995013@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-15995013
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check out the build errors in this branch at http://hydra.cryp.to:8080/jobset/nixpkgs/switch-stdenv-to-gcc-48/errors. GCC 4.8.0 does pretty well, IMHO. Packages using `-Werror` cause trouble, as expected, but those are easy to fix. Other build issues are nastier: `aterm28`, for example, segfaults in the test suite when built with GCC 4.8, and the build itself produces some warnings that look serious.

Anyway, you can get binaries for `x86_64-linux` from that branch by subscribing to its Hydra channel:

```
nix-channel --add http://hydra.cryp.to:8080/jobset/nixpkgs/switch-stdenv-to-gcc-48/channel/latest
```
