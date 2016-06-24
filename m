From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: referencing /dev/disk/by-partuuid/... in postBootCommands hangs after systemd updated from 220 to 225
Date: Fri, 24 Jun 2016 05:41:48 +0000
Message-ID: <16460.c228262555@nixpkgs.nixlore.dev>
In-Reply-To: <16460@nixpkgs.nixlore.dev>
References: <16460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16460#issuecomment-228262555
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tips. @groxxda's guess about `cryptsetup` was right: when I commented out postBootCommands, my system booted fine.

When I have more time, my next step might be to check whether `/var/lib/systemd/random-seed` is writable when postBootCommands is run, based on [this Ubuntu bug report's comments](https://bugs.launchpad.net/snappy/+bug/1462954).

@bendlas, I like your suggestion of moving `/var` out of the way, but I'm worried that will make the state of my system a little confusing, so I'll treat that as a last resort.
