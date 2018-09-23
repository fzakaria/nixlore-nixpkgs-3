From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make: *** No targets specified and no makefile found. Stop.
Date: Sun, 23 Sep 2018 08:15:22 +0000
Message-ID: <47208.c423799779@nixpkgs.nixlore.dev>
In-Reply-To: <47208@nixpkgs.nixlore.dev>
References: <47208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47208#issuecomment-423799779
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sha256 specified as the source for `mysql_fdw` is incorrect, and refers to an [existing fixed output derivation][], which is causing the existing source to be used and the fetch parameters to be ignored. The value should be `1i4xcyd4cs0rpx79ll8x41pv28xqwaydfg34y162b3wybxfp96sk`.

[existing fixed output derivation]: https://github.com/NixOS/nixpkgs/blob/3f883b443cfcbaede0cc8b8171c14178496ea003/pkgs/tools/networking/tcpflow/default.nix#L26
