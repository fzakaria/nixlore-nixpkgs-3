From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: pptp in NetworkManager requires kernel module nf_conntrack_pptp, which is not present by default
Date: Wed, 18 Apr 2018 13:42:09 +0000
Message-ID: <30756.c382390454@nixpkgs.nixlore.dev>
In-Reply-To: <30756@nixpkgs.nixlore.dev>
References: <30756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30756#issuecomment-382390454
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timon37 Until some decision is made you can do git revert 6ac74d6 , and set the networking.firewall.connectionTrackingModules to [ "pptp" ].
