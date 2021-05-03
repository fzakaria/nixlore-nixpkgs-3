From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Relax code style checks in python testing driver's testScripts's
Date: Mon, 03 May 2021 15:37:10 +0000
Message-ID: <72964.c831345965@nixpkgs.nixlore.dev>
In-Reply-To: <72964@nixpkgs.nixlore.dev>
References: <72964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-831345965
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we want some kind of linter, to spot very obvious mistakes, and ensure some consistency in the way tests inside nixpkgs are structured. There's similar efforts to have this for other non-compiled scripts, like piping shellscripts through shellcheck. 

So far, the linter is mostly fine for nixpkgs, it can be disabled for out-of-nixpkgs usage where people don't care, or in-nixpkgs during development.

It could be made more ergonomic, by disabling the line length checks in our existing linter, but so far since [September 2020](https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-687615419) noone bothered enough to tackle this.

I'd personally have huge reservations against simply removing the linter. We should either come up with a more relaxed linter (as the issue title requests), or better docs, so people can use `skipLint` during development, and only need to fight the slightly-overzealous linter in a single pass at the end.
