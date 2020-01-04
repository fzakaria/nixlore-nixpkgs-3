From: "nomelif" <nomelif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bumblebee fails to keep GPU awake
Date: Sat, 04 Jan 2020 22:14:19 +0000
Message-ID: <76932.c570824429@nixpkgs.nixlore.dev>
In-Reply-To: <76932@nixpkgs.nixlore.dev>
References: <76932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76932#issuecomment-570824429
X-GitHub-Login: nomelif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't help here, because bumblebee runs two X servers. The one running on the Nvidia gpu gets its config from another place, specifically ```/nix/store/[hash]-bumblebee-3.2.1/etc/bumblebee/xorg.conf.nvidia```.

Setting ```services.xserver.screenSection``` option modifies the X server living in ```/nix/store/[hash]-xserver.conf```. I am yet to find a mechanism to modify the ```/nix/store/[hash]-bumblebee-3.2.1/etc/bumblebee/xorg.conf.nvidia```-configuration.
