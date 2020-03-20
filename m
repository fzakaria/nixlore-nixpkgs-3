From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken Intel with or without Nvidia Configurations in unstable running XPS 15 9560
Date: Fri, 20 Mar 2020 14:10:13 +0000
Message-ID: <82819.c601720313@nixpkgs.nixlore.dev>
In-Reply-To: <82819@nixpkgs.nixlore.dev>
References: <82819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82819#issuecomment-601720313
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are using unstable consistently, not only importing the unstable nvidia module into a stable system (like me)?

Then try to leave out the intel driver (-> `services.xserver.videoDrivers = [ "nvidia" ]`).

If this doesn't work, please post your `xorg.conf`. I think, the easiest way to find it is to set `services.xserver.exportConfiguration = true`. This links it to `/etc/X11/xorg.conf`.
