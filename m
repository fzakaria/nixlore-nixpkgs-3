From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to start kde
Date: Mon, 26 Mar 2018 21:09:24 +0000
Message-ID: <37720.c376312546@nixpkgs.nixlore.dev>
In-Reply-To: <37720@nixpkgs.nixlore.dev>
References: <37720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37720#issuecomment-376312546
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so after some time spent on this, it turns out that I can `startplasmacompositor` from tty to get a wayland plasma shell running. While the experience is not the smoothest, it's working. `DISPLAY=:0 kwin_x11` still segfaults, even when ran from tty with plasma5 session started from sddm. I am not sure if this is just my machine or something's wrong in nixpkgs.
strace of kwin_x11: [log.txt](https://github.com/NixOS/nixpkgs/files/1849541/log.txt)
(Thank NixOS for having a way to roll back a couple generations)
