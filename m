From: "lambdax-x" <lambdax-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Statically linking readline fails
Date: Mon, 22 May 2017 14:31:25 +0000
Message-ID: <25267.c303117333@nixpkgs.nixlore.dev>
In-Reply-To: <25267@nixpkgs.nixlore.dev>
References: <25267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25267#issuecomment-303117333
X-GitHub-Login: lambdax-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes thanks. From gcc's man page:

> It makes a difference where in the command you write this option; the linker searches and processes libraries and object files in the order they are specified.  Thus, foo.o -lz bar.o searches library z after file foo.o but before bar.o.  If bar.o refers to functions in z, those functions may not be loaded.

It has been a nightmare to compile with readline statically.
