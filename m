From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: 3.7.6 -> 3.8.3
Date: Wed, 28 Feb 2018 02:55:46 +0000
Message-ID: <35958.c369104511@nixpkgs.nixlore.dev>
In-Reply-To: <35958@nixpkgs.nixlore.dev>
References: <35958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35958#issuecomment-369104511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35958&attempt_id=eb09992f-1bda-492a-8820-98b9a7c71661)

Partial log (click to expand)
```
  File "/private/tmp/nix-build-petsc-3.8.3.drv-0/petsc-3.8.3/config/BuildSystem/script.py", line 286, in executeShellCommand
    checkCommand(command, status, output, error)
  File "/private/tmp/nix-build-petsc-3.8.3.drv-0/petsc-3.8.3/config/BuildSystem/script.py", line 239, in defaultCheckCommand
    if status: raise RuntimeError('Could not execute "%s":\n%s' % (command,output+error))
RuntimeError: Could not execute "/usr/bin/install_name_tool -id /nix/store/lvd74a27sknazdah9jas5jdkb2lxbv89-petsc-3.8.3/lib/libpetsc.3.8.dylib /nix/store/lvd74a27sknazdah9jas5jdkb2lxbv89-petsc-3.8.3/lib/libpetsc.3.8.3.dylib":
xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.

make: *** [makefile:280: install] Error 1
builder for '/nix/store/6w053cdkddjmcxpdbxkd9598y8zs6dc4-petsc-3.8.3.drv' failed with exit code 2
error: build of '/nix/store/6w053cdkddjmcxpdbxkd9598y8zs6dc4-petsc-3.8.3.drv' failed
```
