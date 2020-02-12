From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.7.1 -> 0.7.2
Date: Wed, 12 Feb 2020 12:29:50 +0000
Message-ID: <79224.c585183243@nixpkgs.nixlore.dev>
In-Reply-To: <79224@nixpkgs.nixlore.dev>
References: <79224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79224#issuecomment-585183243
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice It turns out that all tests failures are caused by the fact that `checkPhase` runs in an environment which doesn't have file `/etc/resolve.conf` (and it was present when the tests were running inside a Docker container with official NixOS image, which made the issue uncaught). This file path is [hardcoded](https://github.com/bluejekyll/trust-dns/blob/c877d7611d7d2b4ff4094b4a2c017df3ff2cb4f0/crates/resolver/src/system_conf/unix.rs#L29-L31) in `rust-dns-resolver` which Vector uses.

I wonder is there a way to have file `/etc/resolv.conf` in the test environment.
