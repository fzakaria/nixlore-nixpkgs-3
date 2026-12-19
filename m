From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbd: enable strictDeps, structuredAttrs
Date: Sat, 19 Dec 2026 08:09:14 +0000
Message-ID: <600106.r6422473252@nixpkgs.nixlore.dev>
In-Reply-To: <600106@nixpkgs.nixlore.dev>
References: <600106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600106#pullrequestreview-6422473252
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219080914.UQMfv8i0p_XcfUPIPO-X1Y6EGpS8X_k6GWIirGMS0Nc@z>

Approved.

On `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/600106/commits/543fa2676923e2a198236bea8428f186f7bc0ec0) onto [recent nixos-unstable](https://github.com/NixOS/nixpkgs/tree/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6):

- [x] `pkgs{,Cross.aarch64-multiplatform}.nbd` build
- [x] `pkgs.nbd.tests` build/pass
- [ ] `pkgsCross.musl64.nbd` fails to build (`sqlite` fails, also without the commit at hand)
- [ ] `pkgsStatic.nbd` fails to build (also without the commit at hand)
- [ ] `pkgsi686Linux.nbd` fails to build (also without the commit at hand)

Besides, I also backported the commit onto current NixOS 26.11 and tested a netboot scenario where the client uses server disk space via nbd for swapping (tested for client and server), successfully.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
