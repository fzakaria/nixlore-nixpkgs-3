From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] Some work on getting the ARM bootstrap tools working.
Date: Tue, 03 Feb 2015 17:57:36 +0000
Message-ID: <6042.c72700439@nixpkgs.nixlore.dev>
In-Reply-To: <6042@nixpkgs.nixlore.dev>
References: <6042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6042#issuecomment-72700439
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viric I am focusing on the cross bootstrap tools. After all my fixes, they work for armv7 and at least build for armv6. Here's some notes:
- The bootstrap tools unpacking in your branch is before it was changed to use busybox (119ce1ab03d0b3250e9e350f0686e095060014b0). I have fixed it to also use this approach for cross bootstrap-tools as well. In fact the `scripts/unpack-bootstrap-tools-arm.sh` should now be mv'd to `scripts/unpack-bootstrap-tools.sh` but I didn't do to it to avoid native mass rebuild.
- The `make-bootstrap-tools-crosspi.nix` is now a pretty close match to `make-bootstrap-tools.nix`, and I think in the future we can try to consolidate these two into a single file that works for both native and cross.
- The `make-bootstrap-tools-crosspi.nix` now allows easily selecting the exact ARM achitecture to build for (armv6l or armv7l, and armv5tel should be easy to add).

I believe there is value in having working cross-compilation of bootstrap tools. This simplifies porting to new architectures and variants of architectures.

I was specifically having problems using armv6t tools to bootstrap armv7l. The general issue is that the bootstrap gcc is used to build the final glibc. In the mentioned mismatch you end up with glibc compiled for armv6t rather than armv7t.

Finally, I've done fixes specific to armv7t (https://github.com/NixOS/nixpkgs/pull/6077 and https://github.com/NixOS/nixpkgs/pull/6080).
