From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make stdenv build on Debian Squeeze
Date: Fri, 27 Dec 2013 13:35:42 +0000
Message-ID: <1354.c31260409@nixpkgs.nixlore.dev>
In-Reply-To: <1354@nixpkgs.nixlore.dev>
References: <1354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1354#issuecomment-31260409
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just learned that make handles the SHELL variable specially. It does _not_ set it from the SHELL environment variable. But adding it as makeFlags works (just did a small test).

Regarding this pull, isn't this a global issue for all of nixpkgs? Should we perhaps pass SHELL=${stdenv.shell} to make by default (in the standard builder)? 

Ref. http://www.gnu.org/software/make/manual/html_node/Choosing-the-Shell.html#Choosing-the-Shell
