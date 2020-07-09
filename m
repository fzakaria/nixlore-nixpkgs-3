From: "llewxam-kache" <llewxam-kache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Thu, 09 Jul 2020 21:08:32 +0000
Message-ID: <30459.c656352386@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-656352386
X-GitHub-Login: llewxam-kache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant to my interests as well, and I'm also a little confused as to why the systemd service runs as a 'oneshot' instead of continually retrying (maybe at exponential intervals up to 30 seconds)
If you're running this service, presumably you always want it to come up, or at least want to define how many times it tries to restart, right?

Edit:
I think a minor fix for my Ubuntu based install of WG was to change the wg-quick@<name>.service to include `StartLimitBurst=5` (maybe not needed) under [Unit]; change the Type under [Service] to `simple`, and add `Restart=on-failure ; RestartSec=5s`
systemctl daemon-relaod, etc, reboot, looks happy
