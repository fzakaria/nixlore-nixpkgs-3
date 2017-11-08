From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [wip] meson: append new items to the original rpath
Date: Wed, 08 Nov 2017 23:57:13 +0000
Message-ID: <31228.c343001857@nixpkgs.nixlore.dev>
In-Reply-To: <31228@nixpkgs.nixlore.dev>
References: <31228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31228#issuecomment-343001857
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given circumstances, I think that not stripping the binaries is OK.

However, there is a way around it: from Meson patchelf patch code, if `new_rpath` is longer than `old_rpath`, create a file with a magic filename. Then, in `preFixup` or similar, if that file exists, run `export dontStrip=1`. This should satisfy the strip hook:

https://github.com/NixOS/nixpkgs/blob/06527e8217c6273f761e701d909d81f11e2415e1/pkgs/build-support/setup-hooks/strip.sh#L6
