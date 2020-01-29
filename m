From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run Xorg on Intel-Nvidia laptop
Date: Wed, 29 Jan 2020 20:04:16 +0000
Message-ID: <53269.c579935132@nixpkgs.nixlore.dev>
In-Reply-To: <53269@nixpkgs.nixlore.dev>
References: <53269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53269#issuecomment-579935132
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me what worked was getting rid of intel in the drivers, and then using optimus all the way in hardware, including specifying bus IDs. 
Since this cost me several hours I'd better share:

Drivers: https://github.com/jappeace/linux-config/blob/a02ed012013aa7d0b31275f8fda2d8e29e95dff6/configuration.nix#L351

Overcomplicated hardware: https://github.com/jappeace/linux-config/blob/a02ed012013aa7d0b31275f8fda2d8e29e95dff6/hardware/thinkpad.nix#L28

While debugging this shit it helped to cat the /var/log/X.0.log file to see what the X errors are. It also points to the active X11 configuration somehwere in the nix store.

This was for a quadro p2000 mobile nvida card and intel xeon v5
