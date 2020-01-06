From: "abucodonosor" <abucodonosor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evdi broken: /build/source/module/evdi_drv.h:23:10: fatal error: linux/reservation.h: No such file or directory
Date: Mon, 06 Jan 2020 11:21:45 +0000
Message-ID: <74698.c571103660@nixpkgs.nixlore.dev>
In-Reply-To: <74698@nixpkgs.nixlore.dev>
References: <74698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74698#issuecomment-571103660
X-GitHub-Login: abucodonosor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What fails is you build script if you use the all in one patch.

You'll need to adjust your install phase. With the patch applied you can install
normally. EG: make PREFIX=/something DESTDIR=... install, which now installs and symlinks the lib the right way. If you still want to do it manually, the library name is
 libevdi.so.1.6.4 not libevdi.so.
