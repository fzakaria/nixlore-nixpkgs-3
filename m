From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2: fix version & locale directory
Date: Mon, 01 Jun 2015 22:48:35 +0000
Message-ID: <8106.c107739767@nixpkgs.nixlore.dev>
In-Reply-To: <8106@nixpkgs.nixlore.dev>
References: <8106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8106#issuecomment-107739767
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be a bug in the `po/Makefile.in` file.  The AC variable `@DATADIRNAME@` does not get substituted by the `configure` script.  You should file a bug upstream for this.  I suspect that the variable the author is intending to use is `@DATADIR@`.

As far as using `makeFlags` to fix the problem, I think using something like `postPatch`/`postConfigure` and `substituteInPlace` would more clearly show your intention.

Finally, by "environment" I was referring to make's ability to set make variables from environment variables.  I forgot that setting a variable on the command line overrides the variable assignment in the `Makefile` and the environment.  Sorry about that.
