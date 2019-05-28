From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support libGL in non-NixOS Nixpkgs
Date: Tue, 28 May 2019 20:22:36 +0000
Message-ID: <62169.c496674565@nixpkgs.nixlore.dev>
In-Reply-To: <62169@nixpkgs.nixlore.dev>
References: <62169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62169#issuecomment-496674565
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't trying to load host libraries recipe for library version conflicts? I rather think we should have an easy way to install the correct driver libraries with nix.

libGL should be backwards compatible, so binaries compiled with older version of libGL should still work with newer libGL versions. If the system libGL is older, this could be a problem, which is why we would also need a mesa fallback. This is how everyone outside of Nix world distributes binaries (with `/usr/lib` in the RUNPATH), so it's not exactly crazy. We'd definitely want it to be the lowest priority of all the RUNPATHs though.

> I think a better solution is to make it so that if the user puts the correct driver in the user profile (e.g. nvidia-x11), the libraries should be found automatically. The implementation would involve some fiddling with dispatch libraries and driver config files (some config files for these things currently specify a library name only).

I don't think users should be messing with their libGL installation. It should be provided by the system in the same way the kernel or graphics server are. Also consider cases where we aren't installing anything. For instance, nix-bundle apps will not have a modifiable nix profile that a user can add to. We need a way for Nix closures to just work out of the box without installation.
