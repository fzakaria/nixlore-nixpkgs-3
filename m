From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Sat, 05 Jul 2014 22:52:00 +0000
Message-ID: <2821.c48098433@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-48098433
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a little more research on this and it looks like [Lennart](http://0pointer.de/blog/projects/stateless.html) is writing his own [user-id daemon](http://cgit.freedesktop.org/systemd/systemd/tree/src/sysusers/sysusers.c). It re-implements solution 1 in a nicer way than before; now you just have to write a (static) `sysusers.d` file, point systemd to the directory containing those files, and systemd will assign the UID's. It's included in systemd 215, released a few days ago. Assuming we switch to it, that means UID randomization (3) will be a systemd feature request or two. Opened #3191 for switching to systemd-sysusers.

After researching solution 4; it looks like it needs a RBAC like SELinux to properly enforce; I'm guessing we probably don't want to _require_ using a RBAC, so discarding that solution in favor of #3191.

Finally, as for the original issue. I think that `mutableUsers=false` should just go away, as it's fundamentally broken for NixOS to specify UID's; they can only be assigned freely on a clean disk. However, a read-only /etc makes sense regardless of a clean install, so I have filed #3192.

@rickynils do these two changes satisfy your original goals for introducing mutableUsers?
