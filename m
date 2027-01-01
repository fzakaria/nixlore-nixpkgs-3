From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: set --disable-shared configure flags to fix IPX support
Date: Fri, 01 Jan 2027 06:56:46 +0000
Message-ID: <302564.c8275398687@nixpkgs.nixlore.dev>
In-Reply-To: <302564@nixpkgs.nixlore.dev>
References: <302564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302564#issuecomment-8275398687
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be closed along with #302558.

- I checked current `dosbox-x` (2026.12.01) on aarch64-darwin: it links against `libSDL2_net`, I see `Z:\SYSTEM\IPXNET.COM` is present with `ipx=true`, and `IPXNET STARTSERVER` / `STATUS` / `STOPSERVER` seem to work.
- `configure.ac` does not use libtool so doesn't define a `--disable-shared` option.
