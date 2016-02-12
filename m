From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.firewall: We are not good ICMP citizens by default
Date: Fri, 12 Feb 2016 15:26:17 +0000
Message-ID: <12927.c183372799@nixpkgs.nixlore.dev>
In-Reply-To: <12927@nixpkgs.nixlore.dev>
References: <12927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12927#issuecomment-183372799
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin: Well, why should the netfilter be **on** by default, even for servers? It is introducing additional kernel modules (and thus additional complexity) and makes people even lazy to open ports carelessly when they're better off just **not** opening their ports in the first place. Especially if we enable ICMP and maybe also TCP RST for rejecting connections to "closed" ports it doesn't make sense, also adding rate limit using netfilter when there are sysctl options (http://man7.org/linux/man-pages/man7/icmp.7.html) to do it without _adding_ new kernel modules to the attack vector.

I mean we have declarative configuration of services, so if we say "enable a webserver on port 80", we actually _want_ port 80 to be open, if said webserver is _not_ enabled, we simply do not enable the module instead of aimlessly opening ports across the universe, hoping that some netfilter is going to save our asses. A port/service that doesn't exist in the first place cannot be attacked regardless of netfilter or not, so we should rather focus on modules to choose tho most secure listening policy. For example if you have a Hydra running on port 3000 and a Web server on port 80 proxying that Hydra backend, the backend should listen locally **only** either using the loopback interface or UNIX sockets (even better) and _not_ on `::`, hoping that some netfilter would block it. So we have port 80 open to the world and all the netfilter would do is purely redundancy.

Of course I'm not against netfilter in general, there are a lot of use cases where it _does_ make sense, but I'm still against doing so by default.

Also I've made that point already [in the past](https://github.com/NixOS/nixos/issues/55#issuecomment-11260507) but I probably wasn't clear enough back then.
