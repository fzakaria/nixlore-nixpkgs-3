From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: raw sockets capabilities for wine-preloader
Date: Tue, 23 Jun 2026 17:19:57 +0000
Message-ID: <30604.c4781714925@nixpkgs.nixlore.dev>
In-Reply-To: <30604@nixpkgs.nixlore.dev>
References: <30604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30604#issuecomment-4781714925
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is resolved by upstream Wine + a NixOS default, and the original "enable by default" proposal isn't something we'd want today. Suggest closing as obsolete.

1. The motivating case here (Windows ping / IcmpSendEcho) no longer needs CAP_NET_RAW:
2. Wine switched to unprivileged ICMP. Wine MR !384 "winsock: Support fallback to ICMP over SOCK_DGRAM on Linux" makes Wine fall back to unprivileged ICMP datagram sockets (SOCK_DGRAM/IPPROTO_ICMP) instead of raw sockets. That path needs no capability — only the net.ipv4.ping_group_range sysctl.
NixOS already opens that sysctl by default. nixos/modules/tasks/network-interfaces.nix sets net.ipv4.ping_group_range = "0 2147483647" (# allow all users to do ICMP echo requests (ping)).

Comment Assisted-by: claude-code with opus-4.8
