From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pcsclite: refactor
Date: Fri, 10 Feb 2017 00:05:46 +0000
Message-ID: <21991.c278817445@nixpkgs.nixlore.dev>
In-Reply-To: <21991@nixpkgs.nixlore.dev>
References: <21991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21991#issuecomment-278817445
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I played around too.  When it works with sudo, it is not using pcsdlite.  That still works if you totally stop the daemon. Look at the Reader line - when it's working normally it says 'Yubikey' in there.

I ran strace against gpg2 and discovered all the talking to the smartcard is actually through the gpg-agent if you have one running.  I restarted the pcscd.service, pcscd.socket and gpg-agent and it fixed it.  I haven't worked out which one was the real culprit.  I was hoping it was fixed by some of the recent systemd fixes that went into pcsclite, but I think the issue may be with libusb beneath.
