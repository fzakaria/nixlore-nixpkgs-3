From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Thu, 06 Aug 2015 21:14:30 +0000
Message-ID: <8299.c128511004@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-128511004
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone. I have just pushed my changes to [1](https://github.com/hrdinka/nixpkgs/tree/steam/runtime). I have now chosen a much simpler solution.
Instead of picking only runtime libraries that aren't present in the chroot I am now installing the whole runtime and let `ld` do the job.

All magic happens within `extraBuildCommands`. First it copies all essential files from the runtime to the chroot (into `/steamrt`). Then it creates `/steamrt/profile` which sets all environment variables:
- `/steamrt/lib**` is prepended to `LD_LIBRARY_PATH`. This means that `ld` will first look into the runtime. It will only choose NixOS libraries if they weren't found within the runtime
- `/steamrt/bin` is appended to `PATH`—NixOS binaries are prioritized. Keep in mind that there are only few shipped with the runtime.
- `STEAM_RUNTIME=0`

Prioritizing NixOS libraries did not work for me because steam's binaries rely on certain (sub) versions of them. On the other side some of NixOS binaries won't load now because of the same issue. For example `lspci` links to `libpci.so.3` while it actually needs (internal check) `libpci.so.3.20` but steam ships `libpci.so.3.18`. However problems on the NixOS side are easily fixed by wrapping those programs while wrapping all steam games/bins isn't an option.

We could even discuss wrapping all NixOS binaries to only use its own libraries. This way all steam games/stuff will favor the runtime while NixOS binaries wouldn't never leave there healthy environment. I guess this might be the best solution, however wrapping all binaries is kinda hacky.

Further I have added perl (needed by `gdialog` shipped with steam-runtime) and cleaned up a bit by adding `pkgs` into the list scope.

If this works so well for you as it does for me we could even remove all the duplicated libraries from the NixOS side. This way we will end up with an very small chroot, only containing missing libraries for some games, system libs + binaries with their dependencies and finally the steam-runtime.  I think I will try it this anyway—together with binary wrapping this sounds like the holy grail.

Please test the current patch set against your system/games. I will report back when I have tried out the other changes.
