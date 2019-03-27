From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: use $NIX_BUILD_CORES for each of the crates
Date: Wed, 27 Mar 2019 13:44:49 +0000
Message-ID: <57936.c477161219@nixpkgs.nixlore.dev>
In-Reply-To: <57936@nixpkgs.nixlore.dev>
References: <57936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57936#issuecomment-477161219
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is the grain of parallelism we want: rustc alone is not capable of predicting the number of available cores, I believe Cargo does something like that, where the last step is parallelized on all cores. Unfortunately, this would be hard to model in a purely functional way.

If we don't restrict this, Nix runs on all available cores, and each rustc runs on all available cores, so we get n^2 threads, which is really bad for performance (and super heavy on memory).
