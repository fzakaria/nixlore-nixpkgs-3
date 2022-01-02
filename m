From: "j-steinbach" <j-steinbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Sun, 02 Jan 2022 22:23:07 +0000
Message-ID: <80936.c1003784682@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1003784682
X-GitHub-Login: j-steinbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just upgraded my flakes and also encountered this: `kitty`, `alacritty`. `wezterm` or `glxinfo` all fail in some way or another. No home-manager, just regular NixOS.

Any places to look at or commands to run to try and narrow this down? 

E: This happened 21.05. I also have `services.xserver.videoDrivers = [ "nvidia"]` set.

E2: Changed to `services.xserver.videoDrivers = [ "nouveau"]` and now it works. The problem probably stems from kernel + nvidia update.

E3: I fixed this for me for `nvidia` by using both the latest kernel and the drivers from unstable. Before I used the latest kernel from the _stable_ channel.
