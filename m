From: "nmikhailov" <nmikhailov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: linux file capabilities
Date: Thu, 12 Mar 2015 06:44:20 +0000
Message-ID: <6768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6768
X-GitHub-Login: nmikhailov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

TLDR: Currently there is no way to set [capabilities](http://linux.die.net/man/7/capabilities) for a program.

After reading #6235, I decided that it will be nice to add nixos module for wireshark.
Although for many programs and wireshark in particular, its recommended to use granular linux capabilities in favor to more dangerous setuid technique(and I think that we all can agree that additional proxies like setuidWrapper only add more problems security-wise).

It turns out that its impossible to do something like setuidWrapper for capabilities, because of capability inheritance though execv call(eg. you will also need to set capabilities on executed file). So as I see it, capabilities should be set directly in nixstore(which is something that is not currently possible i guess?) and that means that nix daemon should have be able to set capabilities and users should not be able to install packages(at least not special ones). And I guess that should be applied to setuid binaries too, because that situation is not fundamentally different. And that brings up even more problems, eg who should manage groups now(eg i want dumpcap to be executed only by group)?

That being said, I dislike both approaches and i am looking forward to see what can be done about it.
Thanks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6768
