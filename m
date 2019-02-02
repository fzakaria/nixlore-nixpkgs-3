From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting network-manager.service breaks plasma-nm of running session
Date: Sat, 02 Feb 2019 08:38:20 +0000
Message-ID: <52984.c459947323@nixpkgs.nixlore.dev>
In-Reply-To: <52984@nixpkgs.nixlore.dev>
References: <52984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52984#issuecomment-459947323
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm affected by this as well.

> do not restart network-manager.service at rebuild switch, at least if Plasma is enabled. This is the easiest option

I discovered this issue while working on a NixOS module to define NetworkManager connections, and it seems like needs a restart to pick up new connections, or at least a reload. Therefore I hope we can find a solution which works with restarting/loading the service.
