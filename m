From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-vendor: 0.1.13 -> 0.1.23
Date: Sat, 20 Apr 2019 06:06:46 +0000
Message-ID: <57017.c485061833@nixpkgs.nixlore.dev>
In-Reply-To: <57017@nixpkgs.nixlore.dev>
References: <57017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57017#issuecomment-485061833
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the current status of this? It looks like I can't update `ffsend` right now due to the current `cargo-vendor` not understanding a dependency of the form `clip = { version = "0.5", optional = true, package = "clipboard" }` (e.g. where the actual package name doesn't match the dependency name), and this update fixes that.

Incidentally, I can't build this on macOS. I tried merging it into current `master` and building, and `rust_cargo-0.35.0` fails to build, saying it can't find the Security framework (which according to the .drv is not listed as a buildInput).
