From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage is broken
Date: Thu, 10 Aug 2017 12:57:30 +0000
Message-ID: <23282.c321543201@nixpkgs.nixlore.dev>
In-Reply-To: <23282@nixpkgs.nixlore.dev>
References: <23282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23282#issuecomment-321543201
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus: I'm a little slow sorry, I just found a potential source of confusion. I worked on two distinct solutions in the past:

- The small script above in this issue page, trying to use shiny new features of cargo. Its major benefit is to reproduce exactly what cargo does: if you can compile your project locally with cargo, the package will do the same. The main drawback (quite important IMHO) is that libraries are not shared between projects: most crates on https://crates.io depend on the same few libraries such as libc, regex, ring, log, serde, byteorder, bitflags, error_chain… Some of these can be pretty long to compile. Since Rust wants to guarantee a consistent user experience, even though build products made with different versions of the compiler are incompatible, they have to recompile everything every time, at least on most platforms/linux distributions.

- On NixOS, the situation can be largely improved by noticing that nix can do a large part of cargo's job, in a better way, and that is what my PR #24991 is about. The main benefit is not only much smaller compilation times, but also reduced disk space. The difference in productivity is significant when deploying a Rust service with nixops (my new PR makes it about 100 faster to compile, a luxury that no other package manager / devops engine can provide for Rust). The downsides are (1) the packager needs to run a small program to generate a nix file automatically from the Cargo.lock file produced by cargo, and (2) my PR can compile all packages I've every tried, but that's far from all packages that can be compiled by cargo.
