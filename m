From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add background option to dhcpcd
Date: Sat, 07 Sep 2019 08:43:28 +0000
Message-ID: <58526.c529087783@nixpkgs.nixlore.dev>
In-Reply-To: <58526@nixpkgs.nixlore.dev>
References: <58526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58526#issuecomment-529087783
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it, the default behaviour is equivalent to `background` if your ethernet is unplugged and your wifi is unpowered, and equivalent to `waitip` otherwise. The point is that you can't hope to get a connection if you're not plugged in, so there's no point waiting.

Now that we have `dhcpcd` bound to `network-online.target`, defaulting to `waitip` is sensible.

`if-network-up` was silly of me, it should have been `if-carrier-up` or just `default`. Since the option is an enum, I guess we ought to include it or a user won't be able to select the default behaviour at all.
