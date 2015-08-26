From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] reposurgeon: init at 3.28
Date: Wed, 26 Aug 2015 08:36:25 +0000
Message-ID: <9447.c134898322@nixpkgs.nixlore.dev>
In-Reply-To: <9447@nixpkgs.nixlore.dev>
References: <9447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9447#issuecomment-134898322
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails because there's no `/usr/bin/env` in the nix-build chroot. You are probably running `nix-build` without chroot enabled. Please enable it.

```
/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash: /tmp/nix-build-cvs-fast-export-1.32.drv-0/cvs-fast-export-1.32/tests/../cvsconvert: /usr/bin/env: bad interpreter: No such file or directory
/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash: /tmp/nix-build-cvs-fast-export-1.32.drv-0/cvs-fast-export-1.32/tests/../cvsconvert: /usr/bin/env: bad interpreter: No such file or directory
/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash: /tmp/nix-build-cvs-fast-export-1.32.drv-0/cvs-fast-export-1.32/tests/../cvsconvert: /usr/bin/env: bad interpreter: No such file or directory
...
```
