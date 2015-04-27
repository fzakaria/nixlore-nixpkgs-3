From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add support for Rust / Cargo packaging
Date: Mon, 27 Apr 2015 10:33:07 +0000
Message-ID: <7501.c96601081@nixpkgs.nixlore.dev>
In-Reply-To: <7501@nixpkgs.nixlore.dev>
References: <7501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7501#issuecomment-96601081
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very nice!

Question though, did you involve any Rustaceans in your struggles with
cargo? I'd think they'd be interested in helping with this effort...

On Fri, Apr 24, 2015 at 1:22 AM Ricardo M. Correia notifications@github.com
wrote:

> Ok, I've fixed a new bug that I found, where the local registry was being
> ignored because cargo sometimes doesn't seem to like repositories
> downloaded by fetchgit, instead giving out an error that it wasn't able
> to update.
> 
> I'm not sure why this happens sometimes, I've tried to look into it a bit
> but I just don't know much about git internals and I wasn't looking forward
> to start digging into the libgit2 code. After I spent quite some time
> trying to find a workaround, I found out that if I locally create a new,
> from scratch, copy of the repository downloaded with fetchgit, it will
> work fine, so even though this is suboptimal, at least it works reliably
> for now. Hopefully in the future cargo/libgit2 will get fixed and we'll
> just be able to use fetchgit directly.
> 
> On the other hand, I finally got rid of the /proc/self/cwd hack and I'm
> quite happy with the results. This means that buildRustPackage is now
> portable to non-Linux architectures.
> 
> I also did a few cleanups and I added a bunch of comments explaining what
> is being done, especially in the fetch-cargo-deps script.
> 
> Since I was on a roll, I also factored out the patching of the pkg-config
> registry dependency into a more general patching facility, so that in the
> future we have a global place where we can easily patch dependencies
> (instead of duplicating all of these patches in each derivation of a Rust
> program).
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/7501#issuecomment-95746059.
