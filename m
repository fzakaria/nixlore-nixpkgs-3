From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for private subversion repositories
Date: Mon, 13 May 2019 14:21:49 +0000
Message-ID: <61457.c491843212@nixpkgs.nixlore.dev>
In-Reply-To: <61457@nixpkgs.nixlore.dev>
References: <61457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61457#issuecomment-491843212
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really keen on adding more private repo fetchers because they are a pain-in-the-ass to configure/use. In particular, they don't work very well in conjunction with multi-user builds and the Nix daemon (since the nixbld* users somehow need access to the user's credentials).

Adding a `builtins.fetchSubversion` function (similar to `builtins.fetchGit`) would be better, because then fetching is done in the context of the calling user, so there are no issues with access to credentials.
