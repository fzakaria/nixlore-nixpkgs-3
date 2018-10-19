From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Turn on TCP_CONG_ADVANCED which allows TCP BBR to be a module.
Date: Fri, 19 Oct 2018 03:41:26 +0000
Message-ID: <48604.c431235409@nixpkgs.nixlore.dev>
In-Reply-To: <48604@nixpkgs.nixlore.dev>
References: <48604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48604#issuecomment-431235409
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm - 4.18 doesn't seem to have it enabled.

% uname -r                                                                                        ~
4.18.12
 % sudo sysctl -a | grep cong                                                                      ~
net.ipv4.tcp_allowed_congestion_control = reno
net.ipv4.tcp_available_congestion_control = reno
net.ipv4.tcp_congestion_control = reno
 % sudo sysctl net.ipv4.tcp_congestion_control=bbr                                                 ~
sysctl: setting key "net.ipv4.tcp_congestion_control": No such file or directory
net.ipv4.tcp_congestion_control = bbr
