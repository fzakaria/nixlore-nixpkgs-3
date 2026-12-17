From: "shadow-x78" <shadow-x78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orbiscreen: init at 0.53.4
Date: Thu, 17 Dec 2026 23:05:12 +0000
Message-ID: <603919.c7824019130@nixpkgs.nixlore.dev>
In-Reply-To: <603919@nixpkgs.nixlore.dev>
References: <603919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603919#issuecomment-7824019130
X-GitHub-Login: shadow-x78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217230512.gKT9werqrr2KbLgULabSHslRl4zEKtxrEMztpauwcoA@z>

Thanks for the review. Rebased onto master, updated to v0.53.4, restored the PR template, and addressed the comments:

* Removed `Cargo.lock` and switched to `cargoHash`.
* Documented why `doCheck = false` (tests need live DRM/EVDI/uinput/display and sockets).
* Added `shadow-x78` to `maintainers/maintainer-list.nix` in a separate first commit and referenced it in `meta.maintainers`.
* Switched to `buildRustPackage (finalAttrs: { ... })` and narrowed `lib` usage in `meta`.

I read `pkgs/README.md` and will maintain the package here. Orbiscreen is GPL-3.0-or-later with regular releases and CI. Checks are green; ready for another look.
