From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updated rustBeta & rustNightly; renamed rustUnstable to rustNightly
Date: Tue, 29 Nov 2016 21:09:05 +0000
Message-ID: <20780.c263699439@nixpkgs.nixlore.dev>
In-Reply-To: <20780@nixpkgs.nixlore.dev>
References: <20780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20780#issuecomment-263699439
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny That's true. Though I believe using pre-built binaries except for bootstrapping is also discouraged.

My original idea was to share code between just the patchelf part of rust-nightly-nix and nixpkgs. In my WIP branch https://github.com/solson/rust-nightly-nix/tree/stable, you can see that [`patchBin`](https://github.com/solson/rust-nightly-nix/blob/stable/default.nix#L53-L77), bootstrap.nix, and now nightlyBin.nix are all basically the same. I'd want to replace `patchBin` with something like `import <nixpkgs/pkgs/development/compilers/rust/patchBin.nix>`
