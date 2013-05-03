From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-versions-in-one-file
Date: Fri, 03 May 2013 20:10:28 +0000
Message-ID: <310.c17415441@nixpkgs.nixlore.dev>
In-Reply-To: <310@nixpkgs.nixlore.dev>
References: <310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310#issuecomment-17415441
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me clarify: I don't want to rewrite nixpkgs. - I don't want to force this solution on all dervations.
I just think this way of "keeping many versions" is convenient in some places - even if its temporary for testing only.
Its also faster because you don't have to create new files.

If you want to add comments (like I did in the PHP case) - there is one file to document a package. If you have many versions  - documentation is cluttered.

About breakage: Even PHP-5.2 broke - not because PHP-5.2 was changed - but because dependencies changed.
So "not touching old versions" is no guarantee that they keep working.

I personally feel it could be useful for packages which are not used that often - so that tracking down bugs is little bit faster - packages like "apc" for PHP. I see it as util like misc.nix stuff.

Patching like this: https://github.com/NixOS/nixos/pull/153 and the related nixpkgs patch ore more important to the community - because it makes php-fpm just work.
