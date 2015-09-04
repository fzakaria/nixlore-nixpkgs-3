From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove desktopManagerHandlesLidAndPower
Date: Fri, 04 Sep 2015 14:53:32 +0000
Message-ID: <9642.c137758021@nixpkgs.nixlore.dev>
In-Reply-To: <9642@nixpkgs.nixlore.dev>
References: <9642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9642#issuecomment-137758021
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman The problem is that the option is misdesigned; to actually work, it would have to be set in the session like with the background: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/default.nix#L46. It never functioned properly unless you used only gnome or didn't use gnome.

It should have been called "disable logind power handling", but if you want to do that you can just set the Handle options in [services.logind.extraConfig](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix#L521).
