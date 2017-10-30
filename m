From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch/test issue with GNOME
Date: Mon, 30 Oct 2017 12:08:39 +0000
Message-ID: <21439.c340425466@nixpkgs.nixlore.dev>
In-Reply-To: <21439@nixpkgs.nixlore.dev>
References: <21439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21439#issuecomment-340425466
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More specific: The conflict between getty@tt1 and gdm on boot happens only with NVIDIA binary drivers now. On intel cards, both getty@tty1 and gdm can run simultaneously and getty on tty1 will appear whenever you stop gdm (display-manager)
So the conflict with `getty@tty1.service` should remain when nvidia video drivers are used.
