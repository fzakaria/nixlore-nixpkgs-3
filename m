From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Output indices
Date: Mon, 19 Sep 2016 13:42:25 +0000
Message-ID: <18760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18760
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently have a rather painful process to build `command-not-found` support and other things. I was thinking that we could hack the generic `mkDerivation` definition to add a magic `outputIndex` output to every derivation that records in a very simple textual format the contents of `bin` and maybe `lib`. Then `command-not-found` would only pull the `outputIndex` outputs and get a few hundred bytes instead of possibly dozens of megabytes.

It would be nice to index language-specific libraries but I think we can probably get the majority of benefit this way.

This seems fairly easy to add to `mkDerivation`, so I'm really just looking for feedback before making a PR of it.

cc @edolstra @domenkozar @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18760
