From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.YouCompleteMe: update to ee12530df0
Date: Thu, 26 Sep 2013 15:13:41 +0000
Message-ID: <1012.c25175906@nixpkgs.nixlore.dev>
In-Reply-To: <1012@nixpkgs.nixlore.dev>
References: <1012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1012#issuecomment-25175906
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand how nix-repository-manager work, but i don't like these things:
- inline code comments, can't you use some other way to store that meta data outside of nixpkgs repo or in some other file? (for a way how this could be done look in next paragraph)
- dependecy on maintainers server -> i can't update package, because i don't have access to your servers -> if supposedly something goes wrong on your side and i/we can't afford to host files -> no updated packages.
- I can't update by hand, or the only way is that i install nix-repository-manager, that requires haskell, and i don't have an idea about haskell.

Nix would badly need lexical rules for someting like augeas, so updates would be possible without code generation. I think if you generate whole file, it's somehow fine, but generating only some parts is ugly. Nix expression files should be clean and readable.

Besides that i really like vim-addon-manager and i use it myself. It's great that you are able to submit all vim plugins. It would be nice to create general clean solution to automaticly update packages that would still allow updating by hand.
