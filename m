From: "ijohanne" <ijohanne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] androidenv: update generated expressions
Date: Sat, 04 Apr 2020 14:08:16 +0000
Message-ID: <82118.c609033968@nixpkgs.nixlore.dev>
In-Reply-To: <82118@nixpkgs.nixlore.dev>
References: <82118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82118#issuecomment-609033968
X-GitHub-Login: ijohanne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been eagerly awaiting getting the ndkBundle bumped in version (cargo-ndk doesn't work with anything less than 19c, and before this PR goes in - the only one available is 18). I checked out the branch and used `-I nixpkgs=../nixpkgs` to see if this one would remedy everything for me, but I found out that the `pkgs/development/mobile/androidenv/ndk-bundle/make_standalone_toolchain.py_18.patch` doesn't apply when using `androidComposePackages`. I'm not sure why the patch needs to be there (forgive me for missing some history on why regarding that) - but having removed the last three chunks in the diff - it applied cleanly, and I could then use `cargo-ndk` and build packages inside a `nix-shell`. Is it out of scope of this PR to also account for this before it gets merged?
