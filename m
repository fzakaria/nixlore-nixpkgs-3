From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procs: 0.8.11 -> 0.8.13
Date: Sat, 16 Nov 2019 16:53:32 +0000
Message-ID: <72348.c554654303@nixpkgs.nixlore.dev>
In-Reply-To: <72348@nixpkgs.nixlore.dev>
References: <72348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72348#issuecomment-554654303
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dalance @marsam just a heads-up that `procs` fails to build on Hydra for amd64 linux and darwin because of too many file descriptors used during check phase.
See https://hydra.nixos.org/build/106523887 for example.

https://github.com/rust-lang/rust/issues/7772 might be related.
Setting `RUST_RT_TEST_THREADS` env var to a lower number should solve it but I haven't tried to reproduce and test locally
