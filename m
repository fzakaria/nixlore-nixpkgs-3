From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Tue, 14 Nov 2017 18:57:07 +0000
Message-ID: <31150.c344360847@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-344360847
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@P-E-Meunier I see, thanks! I'm also now just modifying the .nix files to get it working, and then I'll see what I can do. In any case, the workspace scenario seems to require some interesting kludging because the source directory is a subdirectory of the repository...

But I'm used to having to externally override the `src` parameter for some packages, so I'll just try to get that working, without modifying Carnix.

Another problem is that I can't seem to use `nix-env -iA` on the ethabi Nix package, because of an error like this:

```
collision between `/nix/store/zbnmsgaim3n331yz5w4l0291v4xb0xnd-rust_carnix-0.4.6/libaho_corasick-3984c92661.rlib' and `/nix/store/yah3s4hi0vpmcw5f8c5mrhzi2dlkrvy9-rust_ethabi-cli-4.0.0/libaho_corasick-3984c92661.rlib'; use `nix-env --set-flag priority NUMBER PKGNAME' to change the priority of one of the conflicting packages
builder for `/nix/store/f56cxd8w101wvqzcr30zdh4h9gzigi6x-user-environment.drv' failed with exit code 2
error: build of `/nix/store/f56cxd8w101wvqzcr30zdh4h9gzigi6x-user-environment.drv' failed
```

In my case ethabi is mostly a dependency of another thing so I might not need to install it as a user package, so it might not be a problem in my case, but it seems like it would be a problem for other apps.

But again, thanks a lot! Nix's Rust support is really coming together.
