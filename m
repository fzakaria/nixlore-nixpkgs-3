From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many of our NixOS services run as root and shouldn't
Date: Mon, 12 Aug 2019 10:20:26 +0000
Message-ID: <11908.c520370215@nixpkgs.nixlore.dev>
In-Reply-To: <11908@nixpkgs.nixlore.dev>
References: <11908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11908#issuecomment-520370215
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone's interested I found out about `net.ipv4.ip_unprivileged_port_start` sysctl option that can be set to 0 to remove the privileged port restriction.

I'll try to explain it again: the "security" mechanism is the following: "I'm talking to \<service\> on \<address\>:<privileged_port>, it must have root premissions, therefore it's secure". This only made sense 30-40 years ago: a hacker couldn't simply set up is own mainframe, become root and mitm your connection but in 2019 we have unix running on watches, being root is meaningless. The correct way to authenticate is to use public key cryptography.

Protecting these ports is only useful if, for example, you have a socket activated sshd and don't want untrusted local users to bind to port 22, basically jamming the connection. I don't know how common this is. Meanwhile if I want to fire up a one-time webserver I have to fiddle with, `setcap` (doesn't work for a script or any binary in the /nix/store because it's read only), or setup port forwarding with `iptables`. If I'm in a hurry I'll end up running it as root, and that's not good.
