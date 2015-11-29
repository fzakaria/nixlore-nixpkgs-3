From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: it seems jack1 cannot be used
Date: Sun, 29 Nov 2015 11:27:10 +0000
Message-ID: <11079.c160404013@nixpkgs.nixlore.dev>
In-Reply-To: <11079@nixpkgs.nixlore.dev>
References: <11079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11079#issuecomment-160404013
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty certain that we should have a solution along those lines; I'm unsure about some details, such as whether it should be put into `/run/jack` or somewhere else.

In more detail:
- `$LD_LIBRARY_PATH` should get extended by `:/run/jack/lib:run/jack-32/lib` by NixOS, perhaps conditionally, based on whether some jack is enabled. There might not be such need as for libGL to support having both 32-bit and 64-bit version at once, but if it's possible for the jack server, it's better to be prepared to eventually support such a scenario via an option (like `hardware.opengl.driSupport32Bit`), and for that we need to have separate paths to avoid the name clash on `libjack.so`.
- When a jack server starts, it should setup those `/run/jack*` paths and symlink the correct `libjack.so*` into it. This will ensure that newly run applications will get the correct one even if you e.g. had both jack server versions in your config and always stopped one and started the other.

I'll leave implementation and testing to you/others ;-) I've never used jack anyway... but feel free to ask.
