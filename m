From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost headers: not recognized as "system"
Date: Sun, 30 Oct 2016 11:11:56 +0000
Message-ID: <15931.c257144992@nixpkgs.nixlore.dev>
In-Reply-To: <15931@nixpkgs.nixlore.dev>
References: <15931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15931#issuecomment-257144992
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a suggestion in a form of  a commit that I was going to turn into a pull request, but I haven't yet tested it well: https://github.com/pschuprikov/nixpkgs/commit/3c36dd98daf3c85dddb50edf093cccd44f4e9d08.

I tried to keep assert messages as intact as possible taking into account that:
- macro containing `__FILE__` can be used outside the file where it was defined
- after preprocessor leaves the file, the value of `__NIX_FILE__` has to be restored (this is relevant only for `#define __NIX_FILE__` approach.
- during development I might want to use e.g., `BOOST_ASSERT`, thus I need `__NIX_FILE__` to be defined.
