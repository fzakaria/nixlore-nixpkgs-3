From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: use C compiler from Nix
Date: Mon, 08 Jul 2019 20:11:46 +0000
Message-ID: <64252.c509373626@nixpkgs.nixlore.dev>
In-Reply-To: <64252@nixpkgs.nixlore.dev>
References: <64252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64252#issuecomment-509373626
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out, after all that work, Darwin was *still* using the wrong compiler, because the `INSTALL` script was setting a hard-coded PATH.  Eesh.

I think it's probably wise to circumvent this script because it tries very hard to avoid the user's suggestions on how to build the software... which means back to the drawing board.   So, I'm closing this for now, and will have something later this week, I hope.
