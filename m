From: "sachin-sankar" <sachin-sankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limusic: init at 1.5.0
Date: Thu, 24 Dec 2026 11:39:50 +0000
Message-ID: <602861.rc5045758112@nixpkgs.nixlore.dev>
In-Reply-To: <602861.rc4936904398@nixpkgs.nixlore.dev>
References: <602861@nixpkgs.nixlore.dev> <602861.rc4936904398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602861#discussion_r5045758112
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limusic/package.nix b/pkgs/by-name/li/limusic/package.nix

It does. Every crate comes from Cargo.lock through cargoHash. This line is the postPatch that handles the one crate that can't build offline. lindera-ipadic's build.rs downloads a dictionary tarball and has no offline switch. So I fetch the tarball with fetchurl (fixed hash) and patch the vendored build.rs to copy it into place instead of downloading it. Nothing here replaces dependency management. It supplies a data file that the crate fetches outside of Cargo.
