From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: it seems jack1 cannot be used
Date: Mon, 16 Nov 2015 23:54:39 +0000
Message-ID: <11079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11079
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington: I just installed jack1 (and uninstalled jack2), and it doesn't start from qjackctl.
It does start from cli, but other programs don't seem to see it.  

~~I don't understand how other programs COULD see it, as they're all built with (lib)jack2.~~

~~I discussed this with @henrytill on IRC, and we came to the conclusion that it could only work if all occurrences of jack2 are replaced by jack, and in all-pkgs.nix, jack=jack2;
Then in configuration.nix, one could override jack to be jack1~~ 
EDITED: Discussion below shows it shouldn't matter that we compile against jack2.

What are your thoughts on this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11079
