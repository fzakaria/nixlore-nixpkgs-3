From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: 0.48.5 -> 0.91
Date: Fri, 06 Feb 2015 12:51:36 +0000
Message-ID: <6167.c73231896@nixpkgs.nixlore.dev>
In-Reply-To: <6167@nixpkgs.nixlore.dev>
References: <6167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6167#issuecomment-73231896
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis is not reliable, but I ran into this error when building it locally

```
building check-local
../share/extensions/test/run-all-extension-tests
/nix/store/pn5ckn51r8g7qbjff5cz1qyhz45q84lf-bash-4.3-p33/bin/bash: ../share/extensions/test/run-all-extension-tests: /bin/bash: bad interpreter: No such file or directory
```

Looks like it can be fixed by calling `patchShebangs`.
