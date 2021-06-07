From: "lietu" <lietu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename virtualisation.* namespace into virtualization.*
Date: Mon, 07 Jun 2021 11:37:58 +0000
Message-ID: <10723.c855852162@nixpkgs.nixlore.dev>
In-Reply-To: <10723@nixpkgs.nixlore.dev>
References: <10723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10723#issuecomment-855852162
X-GitHub-Login: lietu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliasing will lead to people writing inconsistent documentation and guides etc. and end-users end up confused as to what is the right way of doing things. Also aliasing tends to cause issues to automatic verification of things in case of e.g. `* { color: red; colour: blue; }` it will be tougher to tell that one of them is completely ignored.

However in practice I'm sure nobody wants to completely break backwards compatibility if making a transition like this so it would be pretty normal to just make the old commands be flagged as deprecated - remove from docs, give a warning when used, and just automatically call the updated name instead. Similarly e.g. in case of configuration it could be a warning about deprecation + remove from docs + automatic use of correct variable instead.

If you only leave the aliases for the things that exist today and not for anything coming in the future it will naturally be phased out over time without breaking any existing systems.
