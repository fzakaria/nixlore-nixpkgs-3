From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sat, 23 Sep 2017 06:07:19 +0000
Message-ID: <29290.c331613510@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-331613510
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes so `~/.xmonad` being a program configuration file that xmonad uses, it will obviously affect things *if* xmonad is enabled. But if not enabled, then the `~/.xmonad` file laying around should not be affecting things. So similarly, if you only have the `enable = true;` and `layout = "us";` attributes for `services.xserver`, it means that gnome is not enabled, and therefore any such program files laying around from a previous installation of gdm or packagekit should not affect anything. (Because iirc the default display manager is slim.)
