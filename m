From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable /etc/rc.local compatibility via systemd
Date: Mon, 19 Jan 2015 16:58:14 +0000
Message-ID: <5848.c70526236@nixpkgs.nixlore.dev>
In-Reply-To: <5848@nixpkgs.nixlore.dev>
References: <5848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5848#issuecomment-70526236
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arno01: these 20 lines are only a 1-time thing. You could turn them into a nixos module (once). Then all you (and maybe others) need to do it call that for each thingy you want in rc.local.

That amounts to a 1-line-for-each-rc.local-item translation, but with the abovementioned benefits, while avoiding all mentioned pitfalls. Can't get any simpler than that :)

If you find my example non-obvious, you should probably take a look at the [nix manual](http://nixos.org/nix/manual/#ch-expression-language). All I did was take your systemd service description and turned that into a function (which can then be reused). I had the script itself (rc.local commands) be passed in as a function argument, because that's the part that varies, while the rest stays the same. This function is now a very easy way of "building an entire systemd service" for a simple singular command in 1 line. That's the power of nix. You can abstract over tedious stuff like that.

Of course - on any other distribution - I would agree with you that for some simple commands writing an entire systemd service config file is not worth it. Especially if these are all mostly the same (same requires, same service type). 

Another thing I found is that for most things I used to put in rc.local on other distro's, there's a far superior place with nixos. I used to need some user permissions on entries in /dev or correct some directory after a daemon/service started. I used rc.local for that with some clever/dirty waiting/looping, because things like udev rules got overwritten on upgrades, or upgrades would start asking questions about keeping my changes, using the default, or trying to merge them. The rc.local tricks worked most of the time but ofcourse they sometimes lead to hard-to-trace edge-cases.

With nix, there _is_ an initial investment in investigating a proper solution to anything you want. But this pays off every time, because once something works, it will stay like that, even after massive upgrades or full reinstalls. 

Oh, and please update your PR instead of linking to yet another implementation :)
