From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initialize Hound package / module
Date: Sun, 16 Oct 2016 17:21:15 +0000
Message-ID: <19498.c254060245@nixpkgs.nixlore.dev>
In-Reply-To: <19498@nixpkgs.nixlore.dev>
References: <19498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19498#issuecomment-254060245
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised travis doesn't run that check. I have put that command in a script, for my own use. It catches a lot of those eval issues:

```
$ cat ~/bin/nix-check-before-push.sh 
#!/bin/sh
# This checks for evaluation errors in nixpkgs (and nixos?) git repositories.
# Run it before commit/push.

set -x
nix-env -f . -qa \* --meta --xml --drv-path --show-trace >/dev/null || { echo FAILED; exit 1; }
nix-build pkgs/top-level/release.nix -A tarball || { echo FAILED; exit 1; }
```
