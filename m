From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [replace] doesn't replace in rustBuildPackage
Date: Fri, 27 Jan 2017 18:10:19 +0000
Message-ID: <22177.c275733119@nixpkgs.nixlore.dev>
In-Reply-To: <22177@nixpkgs.nixlore.dev>
References: <22177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22177#issuecomment-275733119
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure you are specifying the version inside the [replace] section correctly?

Yes, because `cargo build` is able to handle it correctly, in a `nix-shell` with the same versions of everything as my `rustBuildPackage`.

> you can try to either switch to the unstable branch of nixpkgs/NixOS, or to backport all the Rust-related changes in the unstable branch to your own local git checkout of the stable branch.

I'm working on a modified local checkout of nixpkgs, and I tried this both with my own rustup nightly fetcher, and the one in NixOS unstable.

My problem is, my project requires Rust nightly, and ring 0.6.2 stopped building on nightly this week (I could build it with rustup from January 22nd).
