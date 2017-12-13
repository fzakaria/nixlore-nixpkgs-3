From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build working standalone executables using racket
Date: Wed, 13 Dec 2017 17:52:16 +0000
Message-ID: <11698.c351469669@nixpkgs.nixlore.dev>
In-Reply-To: <11698@nixpkgs.nixlore.dev>
References: <11698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11698#issuecomment-351469669
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko I think you're hitting a different bug.  Racket dynamically loads libraries such as glib, etc.  We fixed this for the racket, raco, drracket, etc. executables by adding a wrapper which sets LD_LIBRARY_PATH to include glib/gtk.  You'd need to do this for compiled executables as well.
