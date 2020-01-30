From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samba smbd started before network is ready
Date: Thu, 30 Jan 2020 13:59:26 +0000
Message-ID: <66520.c580265824@nixpkgs.nixlore.dev>
In-Reply-To: <66520@nixpkgs.nixlore.dev>
References: <66520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66520#issuecomment-580265824
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After having another look at this issue, it seems this will be fixed, once networkd is the default networking implementation.
Then one can rely on systemd-networkd-wait-online.service to wait for the dhcp ip address.
https://github.com/NixOS/nixpkgs/issues/10001

Closing for now.
