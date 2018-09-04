From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Cross-compiled NixOS
Date: Tue, 04 Sep 2018 23:13:34 +0000
Message-ID: <36187.c418547124@nixpkgs.nixlore.dev>
In-Reply-To: <36187@nixpkgs.nixlore.dev>
References: <36187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36187#issuecomment-418547124
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, wait.

> You can see the only use in `pkgs` is to get around a `patchShebangs` bug.

Right, let's consider that

```
find $out -type f -print0 | xargs --null sed -i 's|${stdenv.shellPackage}|${runtimeShellPackage}|'
```

from `pkgs/tools/networking/dhcpcd/default.nix`.

I do understand that `stdenv.shellPackage` is magical here, but am I correct to assume that `stdenv.shellPackage = buildPackages.bash`, but `runtimeShellPackage = hostPackages.bash` (or `targetPackages.bash`?) in the above use case? Can't we simply replace that `runtimeShellPackage` with `pkgs.bash` (which is its definition) and get rid of it?

Also note that while you're right w.r.t. the only use of `runtimeShellPackage`, `grep -r runtimeShell` produces a whole lot of results.

And I'm confused when one is supposed to use `${pkgs.bash}/bin/bash` and when `pkgs.runtimeShell`. Are they not aliases? `pkgs.runtimeShell` is defined as an alias to `${pkgs.bash}/bin/bash`. Is there any magic here? Why do we even need `pkgs.runtimeShellPackage` and `pkgs.runtimeShell`? Most packages refer to `bash` via `${pkgs.bash}/bin/bash`, are they wrong in doing that?
