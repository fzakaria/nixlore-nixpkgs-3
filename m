From: "Ruixi-rebirth" <Ruixi-rebirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binance: init at 2.6.1
Date: Fri, 25 Dec 2026 08:22:19 +0000
Message-ID: <604289.c8060884095@nixpkgs.nixlore.dev>
In-Reply-To: <604289@nixpkgs.nixlore.dev>
References: <604289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604289#issuecomment-8060884095
X-GitHub-Login: Ruixi-rebirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225082219.XEGSisIN8zvBb-Xn1lcDDhwfWmgbfg90Hcn-jviYfMA@z>

> Switched the package to nixpkgs' `electron` instead of bundling Electron 42, and addressed the remaining review points.
> Click to expand code
> 
> Click to expand details
```nix
...
 --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libdbusmenu ]}" \
...
```
Packages like discord and feishu only include libdbusmenu because their bundled Electron runtime depends on it. Since this package uses nixpkgs' system electron, it isn't needed here.

```nix
...
 text = ''
      set -euo pipefail
...
```
writeShellApplication already enables set -euo pipefail by default, so adding it again is redundan.
