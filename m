From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Turn on TCP_CONG_ADVANCED which allows TCP BBR to be a module.
Date: Fri, 12 Apr 2019 00:16:41 +0000
Message-ID: <48604.c482386465@nixpkgs.nixlore.dev>
In-Reply-To: <48604@nixpkgs.nixlore.dev>
References: <48604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48604#issuecomment-482386465
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be working with 5.0.3. I'll drop the PR

colin@akira ~ % uname -r                                                     ~
5.0.3
colin@akira ~ % modprobe tcp_bbr                                             ~
colin@akira ~ % sudo sysctl -a | grep cong                                   ~
net.ipv4.tcp_allowed_congestion_control = reno bbr
net.ipv4.tcp_available_congestion_control = reno bbr
net.ipv4.tcp_congestion_control = bbr
