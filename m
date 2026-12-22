From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/swap: allow using mkswap for swapfiles
Date: Tue, 22 Dec 2026 20:11:49 +0000
Message-ID: <589996.c7966019786@nixpkgs.nixlore.dev>
In-Reply-To: <589996@nixpkgs.nixlore.dev>
References: <589996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589996#issuecomment-7966019786
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222201149.iVf0rbhY6hBUR2dOJkDQ9KlZXFlQhiUQsIqHRt5QS38@z>

I remember that fallocate may create swapfiles with holes which is not supported by Linux (anymore).

I think a safer approach is `mkswap --size <size> --file <path-to-file>` from util-linux.
