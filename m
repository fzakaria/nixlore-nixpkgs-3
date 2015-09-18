From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xf86-input-synaptics: make use of 50-synaptics.conf
Date: Fri, 18 Sep 2015 14:33:07 +0000
Message-ID: <9918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9918
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default synaptics functionality without this file is limited for clickpads: the right soft button area in the bottom right isn't active by default, so the entire pad generates left-clicks (with a single finger).  There is no way to right-drag.

This file defines soft button areas and provides some matching rules.  These settings don't conflict with the synaptics options that NixOS provides.

I would also be happy to add an option for this (`enableUpstreamConfig`, default true?).  CC @abbradar for review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9918
base-commit: d6fd3c4270de9c0c2fcce53cfc4903e916d9a4c2
