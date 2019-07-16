From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: Sandbox the systemd service
Date: Tue, 16 Jul 2019 14:21:25 +0000
Message-ID: <63840.c511837583@nixpkgs.nixlore.dev>
In-Reply-To: <63840@nixpkgs.nixlore.dev>
References: <63840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63840#issuecomment-511837583
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gazally Thanks for the recommendation. I added both options, my gitea is currently running with them and there don't seem to be any issues. It needs `AF_INET` and `AF_INET6`, but not `AF_NETLINK`.
I also added `SystemCallArchitectures` to prevent services from working around the `SystemCallFilter`
