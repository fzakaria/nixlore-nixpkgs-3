From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add hostname to /etc/hosts by default, simplify
Date: Wed, 30 Jan 2019 15:03:59 +0000
Message-ID: <47241.c458976529@nixpkgs.nixlore.dev>
In-Reply-To: <47241@nixpkgs.nixlore.dev>
References: <47241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47241#issuecomment-458976529
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So by no means a problem with this PR but I wanted to note that this broke my dnsmasq configuration. The server that had dnsmasq running would return its ip address along with `127.0.1.1`. which would cause that when I would try to ssh into the dnsmasq server it would instead ssh into localhost. This was my fault for using `/etc/hosts` in the `addn-hosts` option. Hope this may help someone in the future if they run into this issue. I instead created another `/etc/dnsmasq.hosts` file with `environment.etc = { "dnsmasq.hosts".text = ''..........''};`
