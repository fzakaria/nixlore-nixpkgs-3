From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cyrus-sasl is broken on staging
Date: Sun, 10 Jan 2016 01:13:15 +0000
Message-ID: <12279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12279
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on both Linux and Darwin, and both fail in the same way.

The culprit appears to be https://github.com/NixOS/nixpkgs/commit/a472d836f674fe388018aaee75983e3400a77db4, which added [a patch from LFS](https://github.com/NixOS/nixpkgs/commit/a472d836f674fe388018aaee75983e3400a77db4#diff-5a7815c6959a4fffdad035eebcddf9bbR21) that seems to break the Makefile for sasldb by adding `-ldb` as a make target instead of a flag.

@ysangkok what were you going for with that patch? Perhaps some flags from LFS disable building sasldb and thus don't encounter the issue?

I'll probably just patch that make target out of `cyrus-sasl`, but I'm curious why nobody upstream has noticed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12279
