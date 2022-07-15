From: "venikx" <venikx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with private networking + host's NAT enabled does not have external connectivity
Date: Fri, 15 Jul 2022 17:59:45 +0000
Message-ID: <72580.c1185774765@nixpkgs.nixlore.dev>
In-Reply-To: <72580@nixpkgs.nixlore.dev>
References: <72580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72580#issuecomment-1185774765
X-GitHub-Login: venikx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> iptables -t nat -A POSTROUTING -o wlp2s0f0u7 -j MASQUERADE

I really should look into networking and linux more deeply, cause while I don't know why exactly this works. Executing on the host does solve my problem with my containers. Now my container can communicate with the outside world.
