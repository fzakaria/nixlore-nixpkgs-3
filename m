From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Sun, 03 Mar 2019 19:36:59 +0000
Message-ID: <37369.c469055951@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-469055951
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change seems to have broken most all OpenGL-based things in Rust, given that `glutin` [hardcodes the library names](https://github.com/tomaka/glutin/blob/c0b36056bdacdcef989f518d6d17307ac85f0da2/src/api/egl/mod.rs#L40) - this is rather inconvenient when developing things, since this seems to make it impossible to use `nix-shell` alongside Cargo to write and test Rust graphics code.

Edit: Adding `libGL` to the dependencies in my `shell.nix` seems to maybe work? I have no idea whether it's actually rendering stuff on my GPU or using some sort of software OpenGL implementation.
