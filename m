From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jekyll build can't find jekyll-gist
Date: Sat, 18 Feb 2017 22:37:23 +0000
Message-ID: <22238.c280880511@nixpkgs.nixlore.dev>
In-Reply-To: <22238@nixpkgs.nixlore.dev>
References: <22238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22238#issuecomment-280880511
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(in case this is still relevant...)

I don't really understand the details of how ruby stuff works, but as far as I can see you'll need to override the jekyll expression to add the appropriate dependencies — take a look at `pkgs/applications/misc/jekyll`.

You may also be able to load gems from your home directory (which I presume is where gem installed those libraries; for me it doesn't even get that far) by setting the GEM_PATH environment variable as appropriate.

https://nixos.org/nixpkgs/manual/#sec-language-ruby might also be helpful.

Sorry for the fairly vague answer, as I said I don't know much about ruby in general and even less about ruby in nix, but hopefully these are at least some useful avenues for exploration...
