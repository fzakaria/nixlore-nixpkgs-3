From: "firestack" <firestack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck and mount systemd units fail on multidevice bcachefs filesystem
Date: Sun, 15 May 2022 17:24:33 +0000
Message-ID: <72970.c1126982633@nixpkgs.nixlore.dev>
In-Reply-To: <72970@nixpkgs.nixlore.dev>
References: <72970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72970#issuecomment-1126982633
X-GitHub-Login: firestack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure the mount time scales with the amount of data bcachefs needs to read before it can mount it completely. As there's some sort of in memory structure that needs to be built currently (this is planned to be addressed)

(https://www.patreon.com/posts/9293694)
> On larger filesystems, bcachefs's mount times still are too slow - this is really only a stopgap measure until I implement persistent allocation information and a few other things. Fsck performance appears to be quite good compared to other filesystems, though. (Could use benchmarks if anyone wants to run them).

If you want to know what `bcachefs` is doing and if it's stuck somewhere, you should set `options = ["verbose"];`
https://github.com/koverstreet/bcachefs/issues/318#issuecomment-932264367
