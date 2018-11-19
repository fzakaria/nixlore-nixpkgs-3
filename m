From: "blaxill" <blaxill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/firewall: Always use global firewall.allowed rules
Date: Mon, 19 Nov 2018 00:54:02 +0000
Message-ID: <50641.c439742345@nixpkgs.nixlore.dev>
In-Reply-To: <50641@nixpkgs.nixlore.dev>
References: <50641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50641#issuecomment-439742345
X-GitHub-Login: blaxill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right that it adds to more duplication- what I was initially trying to do was keep the extra "default" named interface even when there were network.interfaces.* specified. Since the "default" named interface was created previously in the default constructor for network.interfaces, it was removed when any interfaces were set. Unfortunately I'm not too familiar with nix so I'm not sure how to merge the network.allow* into the "default" named interface, if there is something similar you could point me to I will copy that structure. 

I'll have a tinker and see if I can get something with less duplication.
