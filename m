From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove Unstable Rust Packaging?
Date: Thu, 09 Jul 2015 17:56:27 +0000
Message-ID: <8697.c120087024@nixpkgs.nixlore.dev>
In-Reply-To: <8697@nixpkgs.nixlore.dev>
References: <8697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8697#issuecomment-120087024
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am opposed to removing the unstable Rust packaging.

I use unstable Rust frequently because it's the only way to use certain useful features such as compiler plugins (e.g. all of the lints in [rust-clippy](https://github.com/Manishearth/rust-clippy) require unstable Rust).

I don't find it to be a big burden to keep the unstable Rust compiler updated, since much of the Nix packaging is already shared between the stable and the unstable Rust compilers.

In fact, I already have a patch ready to update unstable Rust to a more recently nightly, but I'm waiting for #8668 to be merged first. I also have a python script that can update unstable Rust to the latest nightly (in fact, to exactly the same commit that the latest nightly has been built from).

I much prefer using this script and compiling from source than downloading and running random binaries from the Internet. Each binary that you download and run increases the chance that your machine is trojaned due to the downloading server having been compromised. It is much harder to trojan a git repository without it being quickly noticed by someone.
