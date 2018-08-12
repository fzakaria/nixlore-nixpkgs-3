From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zswap: loading modules to late
Date: Sun, 12 Aug 2018 04:30:40 +0000
Message-ID: <44901.c412317987@nixpkgs.nixlore.dev>
In-Reply-To: <44901@nixpkgs.nixlore.dev>
References: <44901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44901#issuecomment-412317987
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, if you set `zswap.compressor=lz4` and  `zswap.zpool=z3fold` with  `kernelParams`, and `lz4` or `z3fold` are modules, that's going to always happen. I don't see why it wouldn't be the same case on other distros.

But as you've found out, you can set both of those in `/sys/module/zswap/parameters/`, so just simply don't use `kernelParams` to set them.
