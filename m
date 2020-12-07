From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: If you call wrapProgram twice on the same program, it breaks
Date: Mon, 07 Dec 2020 13:53:06 +0000
Message-ID: <11586.c739931662@nixpkgs.nixlore.dev>
In-Reply-To: <11586@nixpkgs.nixlore.dev>
References: <11586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11586#issuecomment-739931662
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still a problem. I guess this needs an RFC. Ideally, we'd have a wrapper that reads a series of config files (one per wrapping) and then correctly calls the wrapped binary.

This is not always ideal, since scripts are often called as `interpreter scriptfile`, which breaks if the script isn't using the same interpreter.

So we'd need a wrapper per script type, too.

On top of that, it's not that nice to have the wrapped script/executable live in a separately named file. This can be fixed by putting the wrapper in a separate package that symlinks or hardlinks the rest of the package, but then you get into tradeoffs regarding disk cache, dentry count, and executable image sharing.

Urgh.
