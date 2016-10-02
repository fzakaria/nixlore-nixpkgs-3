From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many of our NixOS services run as root and shouldn't
Date: Sun, 02 Oct 2016 17:17:17 +0000
Message-ID: <11908.c250982701@nixpkgs.nixlore.dev>
In-Reply-To: <11908@nixpkgs.nixlore.dev>
References: <11908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11908#issuecomment-250982701
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For services that don't support socket activation, I prefer iptables/nftables based forwarding. `net_bind` allows the service to bind to any privileged port, while with iptables/nftables it can only receive traffic from the pre-specified ports.
