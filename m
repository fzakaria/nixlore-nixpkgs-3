From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Sun, 12 Oct 2025 19:47:02 +0000
Message-ID: <54707.c3395294123@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-3395294123
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/nix/store/lr1x1h9zchxmq9slavgn9d0348xy8f3m-hipblaslt-6.5-unstable-2025-08-21.drv` from nixpkgs 52077cd26040bdd31a2872c5ec9b7262e25d0cb4 just failed to build with 47 GB free in `/tmp`. That's a lot.

(#449880, #451188)

Quick workaround seems to be (still waiting on the build to finish):

```
# run this as root
TMPDIR=/var/tmp nix-store --realise /nix/store/lr1x1h9zchxmq9slavgn9d0348xy8f3m-hipblaslt-6.5-unstable-2025-08-21.drv
```
