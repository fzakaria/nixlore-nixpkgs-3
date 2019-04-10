From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Turn on TCP_CONG_ADVANCED which allows TCP BBR to be a module.
Date: Wed, 10 Apr 2019 13:14:22 +0000
Message-ID: <48604.c481685477@nixpkgs.nixlore.dev>
In-Reply-To: <48604@nixpkgs.nixlore.dev>
References: <48604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48604#issuecomment-481685477
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on 19.03 with the default kernel and I'm getting this:
```
uname -r                                                                                                                                                                                                                                              
4.19.34

sudo sysctl -a | grep cong
net.ipv4.tcp_allowed_congestion_control = reno
net.ipv4.tcp_available_congestion_control = reno
net.ipv4.tcp_congestion_control = reno
```

So, this still seems to be an issue.
