From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update EFL and Enlightenment
Date: Wed, 28 Jan 2015 17:32:06 +0000
Message-ID: <6003.c71877898@nixpkgs.nixlore.dev>
In-Reply-To: <6003@nixpkgs.nixlore.dev>
References: <6003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6003#issuecomment-71877898
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything builds fine locally (linux x86_64 with chroot).

However it seems to me that the elementary library is not properly installed:

`Elementary.h`, line 66, reads: `#include "Efl_Config.h"`

But the file `Efl_Config.h` is provided by efl. It is thus in an unrelated directory.

Maybe the following should help:
1. use angle brackets <>;
2. add `-I` directives with path to efl include dir to the cflags in `elementary*.pc`;
3. make efl a propagated build input of elementary.
