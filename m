From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvswitch : upgrade 2.5.4 -> 2.9.2 and vlans
Date: Tue, 03 Jul 2018 20:15:10 +0000
Message-ID: <35127.c402279369@nixpkgs.nixlore.dev>
In-Reply-To: <35127@nixpkgs.nixlore.dev>
References: <35127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35127#issuecomment-402279369
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can still ping, this means that the IP configuration is still working. I've had problems with dhcpd: when I changed the bridge configuration (eg. adding an interface), running `nixes-rebuild switch` would restart the bridge (erase & recreate) and dhcpd would fail to keep the binding to the interfaces (because they are removed and recreated).

I also found that using `networking.useNetworkd = true` worked best. I couldn't make the scripted interfaces work properly (I think the dependencies are messed up).

Do you have a specific configuration in ssh (such as bind address for example) ?
Do you have access to the machine via a console (to issue debug commands) ?
