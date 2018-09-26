From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures (aarch64)
Date: Wed, 26 Sep 2018 03:06:13 +0000
Message-ID: <45962.c424569365@nixpkgs.nixlore.dev>
In-Reply-To: <45962@nixpkgs.nixlore.dev>
References: <45962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45962#issuecomment-424569365
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ that the Boost 1.55 issue here is that it's not getting properly detected as an ARM system; if you look at [the log](https://nix-cache.s3.amazonaws.com/log/xq8j8bcrkzihcs1m97yv6hwy3xha3dv9-boost-1.55.0.drv), you can see `arm                      : no`, whereas [on 1.59](https://nix-cache.s3.amazonaws.com/log/jn2a8w8c1dvim3f0bb9mdgjq735qlf4p-boost-1.59.0.drv), it correctly determines `arm                      : yes`.

Not 100% sure how to fix this yet, though.
