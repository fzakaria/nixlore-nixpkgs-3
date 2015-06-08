From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Explicit version attributes
Date: Mon, 08 Jun 2015 10:34:25 +0000
Message-ID: <8214.c109945035@nixpkgs.nixlore.dev>
In-Reply-To: <8214@nixpkgs.nixlore.dev>
References: <8214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8214#issuecomment-109945035
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The definition says:

> The version part starts after the first dash not following [sic] by a  letter.

That's a reasonable definition, IMHO, and we have `builtins.parseDrvName` to do the parsing within Nix, so it's easy to work with that definition, too.

Adding an explicit `version` attribute only makes sense if that attribute allowed us to specify name/version pairs that would be illegal otherwise, because if it doesn't then I don't see what we gain from having it. Violating the definition cited above, however, doesn't seem like such a good idea. What is the point? What do we gain? What problem does this solve?

Besides, having an explicit `version` attribute that's _repeated_ inside of `name` seems dubious, too.
