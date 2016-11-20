From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Manual: Container Networking with NM
Date: Sun, 20 Nov 2016 16:14:10 +0000
Message-ID: <20319.c261787390@nixpkgs.nixlore.dev>
In-Reply-To: <20319@nixpkgs.nixlore.dev>
References: <20319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20319#issuecomment-261787390
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that connman disables vmnet, vboxnet, virbr and ifb by default (https://pythonhosted.org/pyconnman/config.html) so I can understand why in NixOS we include ve too. As far as I can tell, NetworkManager doesn't ignore such interfaces by default. I agree that it would be a nicer experience for my situation to not manage virtual ethernet interfaces by default, but I'm concerned that other NetworkManager users will expect the default behavior. For now, I propose we only update the manual.

I've verified that "interface-name:ve-*" works as expected, so I'll update the PR to suggest that.
