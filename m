From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus segfaults with deja-dup installed
Date: Fri, 22 Jun 2018 09:42:31 +0000
Message-ID: <42176.c399386269@nixpkgs.nixlore.dev>
In-Reply-To: <42176@nixpkgs.nixlore.dev>
References: <42176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42176#issuecomment-399386269
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so stepping back a bit and trying to understand the situation. What's the rationale for installing schemas in a non-standard location (which seems to be the underlying issue we keep bumping into)?

Wouldn't it be easier to install the `.xml` files to `share/glib-2.0/schemas/` and deal with `gschemas.compiled` the same way we deal with eg. `icons-theme.cache`?

I'm guessing the trouble is user installs, where https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/system-path.nix#L133 isn't run? Though the fix for that would seem to be to run those hooks when creating user profiles.
