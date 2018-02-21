From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-inotify is deprecated
Date: Wed, 21 Feb 2018 08:41:12 +0000
Message-ID: <34957.c367251815@nixpkgs.nixlore.dev>
In-Reply-To: <34957@nixpkgs.nixlore.dev>
References: <34957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34957#issuecomment-367251815
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please keep in mind that the nixos module only kicks in for the "run syncthing as a system service" and not for any normal users so we are only going to modify user config files if:

a. ```services.syncthing.enable``` and ```services.syncthing.useInotify``` are both true, **and**
b. A user runs another copy of syncthing in parallel to the system-wide instance and uses the systemd unit

For the ```syncthing as a system service``` which is what we configure using the nixos module, it makes sense that ```useInotify``` actually does enable inotify.
