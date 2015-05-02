From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unify the nixos and nixpkgs channel structures?
Date: Sat, 02 May 2015 01:05:50 +0000
Message-ID: <7659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7659
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, as far as I can tell, the `nixos` channel is just the `nixpkgs` channel with a level of indirection and a tiny wrapper to put `nixpkgs` inside a `pkgs` attribute. I've seen a few people on IRC get confused by the weird distinction and it screwed me up a bit when I was trying to publish my own channels too.

Is there a deep reason for the distinction? I realize that lots of people expect it now, but it seems like simplifying it would be good in the long run. Even if we unified it, we could keep a self-referential `pkgs` attribute inside the top-level of `nixpkgs` so that existing references to `nixos.pkgs` wouldn't break. The attribute could emit a deprecation warning when forced.

Am I missing something?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7659
