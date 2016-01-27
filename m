From: "annejan" <annejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtpass: 1.0.6 -> 1.1.0
Date: Wed, 27 Jan 2016 11:03:45 +0000
Message-ID: <12624.c175560847@nixpkgs.nixlore.dev>
In-Reply-To: <12624@nixpkgs.nixlore.dev>
References: <12624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12624#issuecomment-175560847
X-GitHub-Login: annejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The message "NOTE: THIS IS A DEVELOPMENT VERSION!" etc. is not coming from QtPass but possibly from `pass` or `gpg` . .

`gpg: Sorry, we are in batchmode - can't get input`
This is probably caused by having a non-graphical pin-entry set for GPG.

QtPass doesn't wrap the pinentry (for obvious security reasons).

You can set a proper graphical pinentry in `~/.gnupg/gpg-agent.conf` as noted in: https://github.com/IJHack/qtpass/blob/master/FAQ.md#i-dont-get-a-passphrase--pin-dialog

Related: https://github.com/IJHack/qtpass/issues/151
