From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Wed, 14 Mar 2018 20:44:18 +0000
Message-ID: <31263.c373168218@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-373168218
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can patch `libglvnd` to look into `/run/opengl-driver` first, but that wouldn't be that different from just setting `LD_LIBRARY_PATH`, really. Just a bit cleaner.

Yeah, we already do just that -- override `libglvnd` (and other similar libraries like `vulkan-loader`) to look there. I agree that's similar but avoids problems with `LD_LIBRARY_PATH` and friends.

> - non-Nix binaries loaded with their ld-linux on NixOS

Yeah, that's definitely a case which we don't want to support.

> - non-Nix binaries loaded with our ld-linux on NixOS: `NIX_LD_LATE_RUNPATH` and/or `ld.so.cache` provide paths to the common libs your app doesn't explicitly override,

Note: this is a non-existent case outside of FHS environments, otherwise agreed.

> - Nix binaries on non-NixOS: `LD_LIBRARY_PATH`-wrapper like nixGL and/or `libglvnd` for `libGL` emulate NixOS environment, nix binaries work as if they are run under NixOS completely ignoring the host environment (unless you override it explicitly yourself),

If by "environment" you mean installed stuff in `/usr` (sans explicit overrides) then yeah.

Overall that's pretty much what I believed we are going to do. I have half-finished branch moving us to `libglvnd` which I abandoned at that time because Mesa was still believed to be unstable with it.
