From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dbus: snapper CLI fails because of failed dbus system-service discovery
Date: Wed, 25 Sep 2019 20:45:10 +0000
Message-ID: <69404.c535213213@nixpkgs.nixlore.dev>
In-Reply-To: <69404@nixpkgs.nixlore.dev>
References: <69404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69404#issuecomment-535213213
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, after reading dbus source code and how it looks through directories... Pretty sure this was used so we always use the configs at `/etc` even if they're legacy, and I think for `system-services` it doesn't use `XDG_DATA_DIRS`? The embedded configs already include those legacy configs, so probably why it didn't appear immediately broken.

I think I'll just revert that, any other intricacy I won't have the time to help ATM.
