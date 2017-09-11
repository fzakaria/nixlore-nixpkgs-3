From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,nixpkgs: only build essentials on i686
Date: Mon, 11 Sep 2017 12:20:36 +0000
Message-ID: <27923.c328511995@nixpkgs.nixlore.dev>
In-Reply-To: <27923@nixpkgs.nixlore.dev>
References: <27923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27923#issuecomment-328511995
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Load averages are considered by the `-l${NIX_BUILD_CORES}` option to make and equivalents.  I'd personally also try a jobserver, as the current way is prone to fluctuations, but it doesn't seem like it could make a significant difference.
- `ccache` could help significantly, but (1) it's slightly risky for purity (IIRC Eelco might oppose it), and in the current case of quite many build slaves it wouldn't help that much on Hydra, assuming the cache would be local (and distributed ccache would be quite a notrivial setup).
