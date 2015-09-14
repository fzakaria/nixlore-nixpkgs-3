From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild switch" (seemingly) kills networking
Date: Mon, 14 Sep 2015 09:29:00 +0000
Message-ID: <9821.c140015805@nixpkgs.nixlore.dev>
In-Reply-To: <9821@nixpkgs.nixlore.dev>
References: <9821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9821#issuecomment-140015805
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our firewall disables ICMPv4 ping by default (I don't like that default personally). See `networking.firewall.allowPing`. The networking might be restarted by systemd because of some of the other (re)started units, e.g. you have `NetworkManager-dispatcher.service` in there (I'm just guessing).
