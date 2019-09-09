From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkmanager.appendNameservers doesn't do anything
Date: Mon, 09 Sep 2019 18:40:42 +0000
Message-ID: <65925.c529612287@nixpkgs.nixlore.dev>
In-Reply-To: <65925@nixpkgs.nixlore.dev>
References: <65925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65925#issuecomment-529612287
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this be caused by my VPN connection?

This seems likely to me. The DNS setup is overridden by a script that is placed in NetworkManager's [dispatcher.d](https://developer.gnome.org/NetworkManager/stable/NetworkManager.html) and without being aware of any NetworkManager internals my assumption is that there is something in VPN configurations that runs later and takes precedence.

We experimented with running a VM with this option set (with no additional network configuration) and the nameservers showed up as expected.

@l0b0 Could you try this without your VPN config?
