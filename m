From: "javgh" <javgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simple go program from the upstream repository fails to compile
Date: Mon, 08 May 2017 18:03:07 +0000
Message-ID: <25599.c299943236@nixpkgs.nixlore.dev>
In-Reply-To: <25599@nixpkgs.nixlore.dev>
References: <25599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25599#issuecomment-299943236
X-GitHub-Login: javgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, the referenced issue ( https://github.com/golang/go/issues/14669 ) is a red herring. I now realized that it's not related at all.

The real problem is a mismatch between C compilers. The NixOS go package is built using clang, but I tried to use gcc while attempting to compile the small Go program. The problem goes away if I instead use clang.

It seems that the helper ``buildGoPackage`` also uses gcc by default, which then runs into the same problem for certain Go programs. I'll look into that some more and might then open a separate issue for it.
