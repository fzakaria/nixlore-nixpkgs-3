From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[bisected]_Locale_broken_with_nixpkgs_on_Fedora_{29?= =?utf-8?q?=E2=80=A631}?=
Date: Thu, 02 Jan 2020 08:04:02 +0000
Message-ID: <60414.c570139857@nixpkgs.nixlore.dev>
In-Reply-To: <60414@nixpkgs.nixlore.dev>
References: <60414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60414#issuecomment-570139857
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a command/configuration that I could run to show the encoding problems on a non-NixOS machine?

It should show up with mutt running a minimal configuration:
https://paste.centos.org/view/224cda7a

Save this file as ``muttrc`` and fill in the blanks (server, login, pw).
Install mutt with *nix-env*, then invoke it as ``mutt -F muttrc``. In
case you’re not dropped into the inbox folder, type the *c* key, then
*?* to obtain a list. Move up/down (arrow or vim keys should work)
and select the inbox with spacebar.

Once in the inbox the issue will be obvious from message subjects
that contain non-ascii codepoints.
