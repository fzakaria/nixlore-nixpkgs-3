From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl.bin depends on perl because of c_rehash
Date: Tue, 01 Nov 2016 08:25:13 +0000
Message-ID: <19965.c257512361@nixpkgs.nixlore.dev>
In-Reply-To: <19965@nixpkgs.nixlore.dev>
References: <19965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19965#issuecomment-257512361
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting idea with the script, but it apparently has some downsides with `which c_rehash` and environment collisions. I didn't want to act on this myself, as I didn't see much to gain:
-  there are very few explicit `openssl.bin` references in nixpkgs and I don't expect many more implicit ones;
- perl is a very common dependency &ndash; in particular, nixos users are forced to depend on it anyway.
