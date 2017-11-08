From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [wip] meson: append new items to the original rpath
Date: Wed, 08 Nov 2017 23:47:30 +0000
Message-ID: <31228.c343000029@nixpkgs.nixlore.dev>
In-Reply-To: <31228@nixpkgs.nixlore.dev>
References: <31228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31228#issuecomment-343000029
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've spent an hour trying to find a workaround, to no avail. `patchelfUnstable` in Nixpkgs doesn't include NixOS/patchelf#117, but even after building patchelf from master and applying NixOS/patchelf#127 on top of it, expanding rpath size beyond original capacity and then stripping the binary leads to a segfault.

Cross-reference: https://github.com/NixOS/patchelf/issues/10#issuecomment-342998148
