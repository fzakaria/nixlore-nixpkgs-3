From: "busti" <busti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos forwardports not working for me
Date: Fri, 21 Jan 2022 20:34:10 +0000
Message-ID: <28721.c1018839619@nixpkgs.nixlore.dev>
In-Reply-To: <28721@nixpkgs.nixlore.dev>
References: <28721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28721#issuecomment-1018839619
X-GitHub-Login: busti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to add the following iptables rule to make it work
```
networking.firewall.extraCommands = "iptables -t nat -A POSTROUTING -d <destination_ip> -p tcp -m tcp --dport <destination_port> -j MASQUERADE";
```works for both tcp and udp
