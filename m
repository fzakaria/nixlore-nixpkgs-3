From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Load ehci_hcd before ohci_hcd and uhci_hcd
Date: Sun, 13 Jul 2014 02:01:57 +0000
Message-ID: <3180.c48829480@nixpkgs.nixlore.dev>
In-Reply-To: <3180@nixpkgs.nixlore.dev>
References: <3180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3180#issuecomment-48829480
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried rebooting, and it turns out this patch doesn't actually fix the warning; there's some sort of race so the message shows up randomly, with or without the patch. I wonder if the modprobe rules are even being read at all; from the ordering in the log, all this stuff is happening in stage-1-init.sh and the initrd, which doesn't seem to be rebuilt after applying this patch.
