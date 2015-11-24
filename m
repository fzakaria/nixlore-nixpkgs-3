From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: it seems jack1 cannot be used
Date: Tue, 24 Nov 2015 17:37:20 +0000
Message-ID: <11079.c159350931@nixpkgs.nixlore.dev>
In-Reply-To: <11079@nixpkgs.nixlore.dev>
References: <11079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11079#issuecomment-159350931
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @x42, for explaining that it's required to use the same `libjack.so` in client and server, even if only minor version numbers differ.

The situation seems very alike to libGL and friends which are symlinked from `/run/opengl-driver{,-32}/lib` to the currently chosen implementation (and that path is in `$LD_LIBRARY_PATH`). We could use the same mechanism; we could even put libjack.so next to libGL.so &ndash; it would be a misnomer though. Using a single dir for `$LD_LIBRARY_PATH` still seems to have some advantages, as we have VDPAU in there already, for example, and who knows how many similar "driver" designs will be discovered in future.
