From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust platform: cross-compilation correct libs for build platform linking
Date: Thu, 17 Dec 2026 05:10:03 +0000
Message-ID: <592304.c7795871247@nixpkgs.nixlore.dev>
In-Reply-To: <592304@nixpkgs.nixlore.dev>
References: <592304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592304#issuecomment-7795871247
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this same cross-compilation issue (with `onig_sys` via `syntect` when cross-compiling `oh-my-pi` to `aarch64-linux`), opened a duplicate in #603459, and just closed it in favor of this PR.

Two small things worth considering here (or in a follow-up):

1. Exporting `HOST_PKG_CONFIG_PATH="$PKG_CONFIG_PATH_FOR_BUILD"` (when `! -v HOST_PKG_CONFIG_PATH`) alongside `HOST_PKG_CONFIG` helps build scripts that inspect `HOST_PKG_CONFIG_PATH` directly rather than relying solely on the Nix `pkg-config` wrapper.
2. For `PKG_CONFIG_ALLOW_CROSS`: some Rust crates rely on `pkg-config-rs` *not* running when cross-compiling unless opted in, while derivations that explicitly declare `pkg-config` + target libraries want it enabled. Instead of defaulting `PKG_CONFIG_ALLOW_CROSS=1` unconditionally on cross builds, it could branch on whether the derivation opted in to `pkg-config` (for example, only setting it when `PKG_CONFIG_ALLOW_CROSS` is unset and the derivation opted in via `pkg-config` / an explicit opt-in flag).
