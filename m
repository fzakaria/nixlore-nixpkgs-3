From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Plasma 5] Reverse/natural scrolling doesn't stick
Date: Sun, 03 Feb 2019 00:04:24 +0000
Message-ID: <51875.c460010508@nixpkgs.nixlore.dev>
In-Reply-To: <51875@nixpkgs.nixlore.dev>
References: <51875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51875#issuecomment-460010508
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested a bit today by loading an i3 session. Turns out I was confused about `services.xserver.libinput.tappingDragLock = false;` and I wanted `tappingDrag`, which I specified using `xserver.libinput.additionalOptions`. Apparently this `tappingDrag` xserver option isn't being disregarded when using KDE, possibly because KDE hasn't set up configuring it from their GUI yet. I can reproduce the issue of `services.xserver.libinput.naturalScrolling = true;` not being respected on 19.03pre166987.bc41317e243 (Koi).
