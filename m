From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: Enable support for AV1 decoding via dav1d by default
Date: Mon, 12 Aug 2019 18:32:32 +0000
Message-ID: <66527.c520542741@nixpkgs.nixlore.dev>
In-Reply-To: <66527@nixpkgs.nixlore.dev>
References: <66527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66527#issuecomment-520542741
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  should we rename the option to av1DecodingSupport (or add libaom as well)?

Imo this is mostly a closure size issue, it looks like we can amend the `libaom` derivation the reduce the closure size enough that adding `libaom` is a no-brainer.
If that's really the case we should just add `libaom` too. I'll investigate!

>  is AV1 decoding relevant enough to enable it by default? The file contains the following note:

Yes, my take at least on the `ffmpeg` packages is that `ffmpeg_4` should support playback of pretty much anything not too esoteric. The fact that youtube now serves av1 is reason enough alone to enable it by default.
