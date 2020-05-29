From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minecraft-server: add fifo controll and stop warning
Date: Fri, 29 May 2020 13:27:56 +0000
Message-ID: <88432.r420937917@nixpkgs.nixlore.dev>
In-Reply-To: <88432@nixpkgs.nixlore.dev>
References: <88432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88432#pullrequestreview-420937917
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Other than the minor bits in the review, my only other concern is:
```bash
$ systemctl stop minecraft-server
Warning: Stopping minecraft-server.service, but it can still be activated by:
  minecraft-server.socket
```

For what we use the socket for, I don't think it makes sense for it to be allowed to start the service. If there's no way to turn this off then I guess we'll just roll with it though.
