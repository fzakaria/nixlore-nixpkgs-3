From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munin: refactor package and add nixos service
Date: Sat, 19 Oct 2013 10:27:22 +0000
Message-ID: <1090.c26647495@nixpkgs.nixlore.dev>
In-Reply-To: <1090@nixpkgs.nixlore.dev>
References: <1090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1090#issuecomment-26647495
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here: https://gist.github.com/7053981

I ran `munin-node-configure --suggest --shell --servicedir=/tmp/munin-plugins/ | /bin/sh` on the command line and that worked just fine. /tmp/munin-plugins/ was filled with plugin symlinks.

I'm guessing the problem might be that the first time I did nixos-rebuild there was a warning or error about missing munin user. Maybe that caused munin-node-configure to not work. And muninPlugins is only built once, so doing nixos-rebuild now doesn't cause a rebuild of the plugins directory. I think I cannot get out of this state unless I manually delete the muninPlugins store path and rebuild.

I'm wondering whether we want muninPlugins to be built just once or on each system activation. My plugins list (the one I created manually) contains network interface specific links like if_enp3s0, if_vboxnet0, and if_virbr0.
