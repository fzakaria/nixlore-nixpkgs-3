From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add support for Rust / Cargo packaging
Date: Mon, 27 Apr 2015 16:00:34 +0000
Message-ID: <7501.c96723297@nixpkgs.nixlore.dev>
In-Reply-To: <7501@nixpkgs.nixlore.dev>
References: <7501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7501#issuecomment-96723297
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question though, did you involve any Rustaceans in your struggles with
> cargo? I'd think they'd be interested in helping with this effort...

I opened cargo issue 1330 and was then told to open another issue (cargo issue 1334), but in the end there didn't seem to be any interest in what I was proposing...

At this point I'm not even sure what I'd like to propose anymore. Although I'm tempted to want a more traditional approach to packaging Rust libraries, such as what we do for other languages, their suggested use of `cargo fetch` also has its advantages, such as less maintenance burden for distro packagers and more guaranteed compatibility between Rust libraries and Rust programs.

The only major worry I have with the way cargo bundles Rust libraries is the way cargo / rustc wants to statically link almost all library dependencies.

Specifically, I am concerned about the difficulty of ensuring we are not shipping any Rust program with a statically linked library with known security vulnerabilities.

But I'm also thinking that assuming most Rust programs will depend on libraries that are in the `crates.io` registry, it shouldn't be too hard to check that we are not shipping any vulnerable libraries. Especially given that all libraries in the registry are versioned, we could just maintain a registry of security-vulnerable library versions, and during the build of a package we just make sure that "cargo fetch" didn't download any of these vulnerable versions...

It would be more difficult to do this for git-based dependencies, though...
