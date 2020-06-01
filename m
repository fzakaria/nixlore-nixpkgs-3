From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minecraft-server: add fifo controll and stop warning
Date: Mon, 01 Jun 2020 13:44:35 +0000
Message-ID: <88432.c636869214@nixpkgs.nixlore.dev>
In-Reply-To: <88432@nixpkgs.nixlore.dev>
References: <88432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88432#issuecomment-636869214
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Other than the minor bits in the review, my only other concern is:
> 
> ```shell
> $ systemctl stop minecraft-server
> Warning: Stopping minecraft-server.service, but it can still be activated by:
>   minecraft-server.socket
> ```
> 
> For what we use the socket for, I don't think it makes sense for it to be allowed to start the service. If there's no way to turn this off then I guess we'll just roll with it though.

The only way I see is to run a PostStop script which calls systemd to stop `minecraft-server.socket`. Unsure if we want this
