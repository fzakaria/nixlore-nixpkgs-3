From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Emacs now can access all NixOS info files
Date: Mon, 17 Aug 2015 11:58:28 +0000
Message-ID: <8519.c131794561@nixpkgs.nixlore.dev>
In-Reply-To: <8519@nixpkgs.nixlore.dev>
References: <8519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8519#issuecomment-131794561
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Being a passionate Emacs user I'm :-1: against this patch too.

I think a proper solution should check mtimes of all the things in
`$INFOPATH` and compare the maximal mtime with an mtime of a cache dir
somewhere `$XDG_RUNTIME_DIR`, and then recreate it as needed. All in a
profile initialization script.
