From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostapd service, degrated systemd dependencies
Date: Fri, 17 Jun 2016 17:23:45 +0000
Message-ID: <16090.c226829704@nixpkgs.nixlore.dev>
In-Reply-To: <16090@nixpkgs.nixlore.dev>
References: <16090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16090#issuecomment-226829704
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qknight 
As you can see from your logs `hostapd` starts without errors in both cases and the problem is really with the bridge.
I'm not using scripted network interfaces myself, and have no detailed knowledge how they _should_ work.
To investigate further it would be handy to see the outputs of
- `systemctl status br0-netdev.service` or better `journalctl -u br0-netdev.service`
- `systemctl cat br0-netdev.service`
- `systemctl list-dependencies --after br0-netdev.service` (maybe in both cases: with your _fixed_ hostapd.service and my simplified version)

and optionally
- `systemctl list-dependencies network.target`
