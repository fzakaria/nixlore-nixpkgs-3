From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses: add --enable-symlinks in configure flag
Date: Thu, 30 Jan 2014 07:45:38 +0000
Message-ID: <1633.c33666358@nixpkgs.nixlore.dev>
In-Reply-To: <1633@nixpkgs.nixlore.dev>
References: <1633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1633#issuecomment-33666358
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wavewave: I don't know about anything better you could have done. It's only the fact that we haven't solved yet how to test changes that rebuild lots of things.

Besides, I strongly believe stdenv should not depend on such things as ncurses. If I read the build-time graph correctly, the dependency is only through texinfo. For generating docs we don't need ncurses at all, and that's the main use in nixpkgs AFAIK. Maybe we should split into ncurses and ncursesInteractive, like it's for bash (for example).
