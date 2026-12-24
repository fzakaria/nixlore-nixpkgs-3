From: "sachin-sankar" <sachin-sankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limusic: init at 1.5.0
Date: Thu, 24 Dec 2026 11:40:55 +0000
Message-ID: <602861.rc5045766976@nixpkgs.nixlore.dev>
In-Reply-To: <602861.rc4936889420@nixpkgs.nixlore.dev>
References: <602861@nixpkgs.nixlore.dev> <602861.rc4936889420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602861#discussion_r5045766976
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limusic/package.nix b/pkgs/by-name/li/limusic/package.nix

These aren't Rust crates. All crates are vendored from Cargo.lock through cargoHash, so Cargo.toml and Cargo.lock are already handling dependency management.

The fetchurl calls are for two non-crate files that crate build scripts try to download at compile time. The Nix sandbox has no network, so they have to be supplied up front:

librusty_v8 is a prebuilt V8 static library. The v8 crate (pulled in through deno_core) downloads it in its build.rs. It's passed in through RUSTY_V8_ARCHIVE, the crate's supported offline mechanism, the same way nixpkgs' deno does it.
The IPADIC tarball is the MeCab dictionary data that lindera-ipadic's build.rs downloads and compiles. That crate has no offline option, so postPatch makes the build script copy the pre-fetched file instead.
