From: "unjordy" <unjordy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Fri, 05 Jun 2015 19:46:02 +0000
Message-ID: <8186.c109418753@nixpkgs.nixlore.dev>
In-Reply-To: <8186@nixpkgs.nixlore.dev>
References: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186#issuecomment-109418753
X-GitHub-Login: unjordy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman Excellent point about `depssha256` potentially changing with a `cargo update`, and I hadn't realized Cargo builds don't allow linking in dependencies in external packages. As for crates that exclude a `Cargo.lock` (and now disregarding most libraries for the reason you gave), I can come up with two legitimate instances where `Cargo.lock` would be excluded.

The first instance is bare metal development projects like [zinc.rs](https://github.com/hackndev/zinc), which use Cargo to pull in dependencies and a separate build system to compile a binary. But the bare metal projects are a poor fit for packaging of any kind right now.

The second instance is a library which exposes a C ABI interface and outputs a library that can be used by gcc or clang. In this case, it's correct for them to exclude `Cargo.lock` and for us to include the package in nixpkgs with the C ABI libraries as the build output. I was actually looking at a popular Rust library that does this last week, but I'm drawing a blank on which one it was right now. This will certainly be a popular use case in the future, but it's a bit of an edge case at the moment. If someone runs into `Cargo.lock` issues packaging one of these libraries for nixpkgs, your notes about patching `Cargo.lock` into the sources should be very useful.

For reference (and since this may come in handy for Rust devenvs), what is the procedure to run `cargo update` against the system rustRegistry instead of crates.io?
