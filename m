From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: add standalone module to configure it
Date: Wed, 13 Feb 2019 03:35:24 +0000
Message-ID: <55635.c463043893@nixpkgs.nixlore.dev>
In-Reply-To: <55635@nixpkgs.nixlore.dev>
References: <55635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55635#issuecomment-463043893
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit right now I would say it just gives better error messages (typecheck) than plain nix errors when generating the vimrc. 
I just updated the neovim to use it. You don't need to change anything.
The module can serve as documentation as to what parameters to pass to the neovim wrapper. The current vim `configure` attrset is confusing with nested sets, i.e., it's hard to configure vim without the wiki. I've seen seasoned nixos users fail to explain how to configure vim which shouldn't be the case. 
Eventually I would like to get rid of configure's nested sets but right now I keep it for backwards compability and see if this can be merged first.

It seems like these kind of isolated modules don't appear in `man configuration.nix`, is there a way ? or that wouldn't make sense ? or generate `man neovim.nix`
