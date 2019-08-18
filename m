From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin bug on Hydra
Date: Sun, 18 Aug 2019 20:02:32 +0000
Message-ID: <66811.c522350828@nixpkgs.nixlore.dev>
In-Reply-To: <66811@nixpkgs.nixlore.dev>
References: <66811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66811#issuecomment-522350828
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some debugging I was able to reproduce, but this issue seems to have been present since the stdenv uses llvm 7. The occurrence rate just meems much higher, 9/10 failures on the hydra hosts compared to 1/30 on my machines. The following can be used to trigger this locally.

```nix
with import ./. {};

darwin.CF.overrideAttrs (drv: {
  buildPhase = ''
    for i in {1..512}; do
        rm Build/CoreFoundation/Base.subproj/CFRuntime.c.o || true
        ninja -j$NIX_BUILD_CORES || exit 100
    done
  '';
})
```
One of the flags in here might be the culprit, but I don't have time to investigate further. [CFRuntime-28db57.txt](https://github.com/NixOS/nixpkgs/files/3513494/CFRuntime-28db57.txt)

What should happen in cases like this and what "supported platforms" mean for the status of staging merges, etc. is probably something that should be formalized. Since this has impact on unstable as well as merge requests (ofborg) I think merging large staging failures shouldn't be done lightly IMHO.
