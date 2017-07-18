From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pinentry: add GNOME frontend
Date: Tue, 18 Jul 2017 20:50:04 +0000
Message-ID: <27468.c316193508@nixpkgs.nixlore.dev>
In-Reply-To: <27468@nixpkgs.nixlore.dev>
References: <27468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27468#issuecomment-316193508
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As previously, the gnupg-agent accesses incorrect path when I try to sign something:

Yes, you have to set the path in `$HOME/.gnupg/gpg.conf` or `$HOME/.gnupg/gpg-agent.conf`. Just overriding the `pinentry` attribute is not going to change the path in `gnupg`; you would have to patch `gnupg` to do that.
