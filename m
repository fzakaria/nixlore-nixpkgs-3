From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimagekit: init at 20180727
Date: Mon, 06 Aug 2018 18:08:32 +0000
Message-ID: <44520.c410799576@nixpkgs.nixlore.dev>
In-Reply-To: <44520@nixpkgs.nixlore.dev>
References: <44520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44520#issuecomment-410799576
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer

TBH, after playing with nix-bundle (it's pretty awesome, thanks for making it) I think that it should be slurped into nixpkgs.

Like wouldn't it be awesome if one could just do `nix-build ./default.nix pkgsAppImage.emacs` (or whatever else) and distribute the result. With nix-bundle integrated into nixpkgs the answer to the general question of "What is the most simple way to turn my app into AppImage on any distro?" would be "Install nix, package your app for nixpkgs." That would work for cross-compilation too almost automagically, which is very hard to do with other tools I'm aware of. And it would also solve the problem of nix installer for non-NixOS not working on distros with different libcs (which was my motivation in making this; it's easy to forget that other things exist when using nix, but I was recently reminded that they do, and my first idea was to just install nix there, but it failed :( so I played with nix-bundle till I hacked something that worked good enough, the whole thing would've been much better if nix was distributed as a self-sufficient bundle).
