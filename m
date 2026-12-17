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

Thanks for the review and for the pointers.

I rebased the PR onto current master, updated it to v0.53.4, restored the default PR template, and addressed the comments:

- Removed the committed Cargo.lock; the derivation now uses cargoHash.
- Documented why `doCheck = false` (tests need live DRM/EVDI/uinput/display and socket resources).
- Added `shadow-x78` to `maintainers/maintainer-list.nix` in a separate first commit and referenced them in `meta.maintainers`.
- Switched to `buildRustPackage (finalAttrs: { ... })` and narrowed `lib` usage in `meta`.

I have read `pkgs/README.md`; Orbiscreen is an actively maintained GPL-3.0-or-later Linux desktop application with regular releases and CI, and I am willing to maintain it here. The PR's checks are green now; could you take another look?
