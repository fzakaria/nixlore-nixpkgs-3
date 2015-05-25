From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added config options for systemd-coredump functionality.
Date: Mon, 25 May 2015 00:32:15 +0000
Message-ID: <6168.c105081566@nixpkgs.nixlore.dev>
In-Reply-To: <6168@nixpkgs.nixlore.dev>
References: <6168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6168#issuecomment-105081566
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I tried to rebase this work onto master recently, and most of the config file stuff that used to be in `systemd.nix` was moved out. So I moved the coredump stuff completely out of `systemd.nix` and now it is in its own module. This should be much easier to merge anyway, and my last commit reflects that.

I removed the `--enable-coredump` flag, since it would be good to merge this into master before it diverges again. Please merge this into master sooner than later; this is the kind of functionality I use daily for developing/debugging services.

I also remove the comment suggesting that a reboot would be required, since it appears that changes to the `boot.kernel.sysctl` option affect the system immediately.
