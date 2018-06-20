From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome3 on Wayland sets `SSH_AUTH_SOCK` which breaks stuff
Date: Wed, 20 Jun 2018 15:10:30 +0000
Message-ID: <42291.c398786741@nixpkgs.nixlore.dev>
In-Reply-To: <42291@nixpkgs.nixlore.dev>
References: <42291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42291#issuecomment-398786741
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're correct of course about the integrated env. And I indeed want a different keyring because gnome keyring does not support GPG smartcards which I heavily rely on. I can' ssh anywhere if gpg-agent is not an ssh-agent ...  BTW. This whole architecture of bunch of agents pretending to be each other and intercepting their own sockets is bizarre in the first place and I'm already used for this to be a problem whatever distro I use. :/

Actually, after quickly googling about it, it seems that newer gnome-keyring do support GPG smartcards: https://wiki.debian.org/Smartcards/YubiKey4#GNOME_Keyring , but it has to be configured in yet another place. Making all of this pieces work together well is probably outside of the scope of this github issue.

Please let me know if there's anything I could do beyond #42293 - please note I'm not very familiar with nixpkgs internals.
