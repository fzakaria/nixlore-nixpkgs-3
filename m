From: "velovix" <velovix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Google's Xi-editor
Date: Wed, 10 Jan 2018 04:50:23 +0000
Message-ID: <32713.c356499102@nixpkgs.nixlore.dev>
In-Reply-To: <32713@nixpkgs.nixlore.dev>
References: <32713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32713#issuecomment-356499102
X-GitHub-Login: velovix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some experimentation for this. I'll post my findings here if anyone wants to pick up where I left off.

From what I can tell, xi-editor should be build-able with `rustPlatform.buildRustPackage`. The only catch is that the Rust code is in the rust/ directory instead of in the root of the repository. I haven't found a way yet to tell `buildRustPackage` that the source is in that directory, so it complains about the lack of a `Cargo.lock` file.

It should also be noted that the repository contains only the core of the editor. A front-end is required to actually use it. If we're providing this package, we'll probably also want to provide at least one front-end package to go with it.
