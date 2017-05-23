From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: An easy way to reset any mutable state in a declarative container
Date: Tue, 23 May 2017 18:08:57 +0000
Message-ID: <26029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26029
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For an imperative container, I can just destroy it and create a new one with the same configuration, but with a declarative container it's kind of awkward to need to `nixos-rebuild switch` twice, once to remove it, and once to add it back. It would be nice if it were easy to say "wipe the entire /var/lib/containers/<myname> directory and then repopulate it with the default filesystem structure". We could even have a `nixos-container state-reset` command that ensures nothing's running and then wipes and re-initializes the filesystem.

cc @edolstra @globin who have been fairly active in that space

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26029
