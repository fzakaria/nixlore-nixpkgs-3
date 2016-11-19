From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs25Macport does not register as an OS X app on OS X
Date: Sat, 19 Nov 2016 01:10:05 +0000
Message-ID: <20514.c261681410@nixpkgs.nixlore.dev>
In-Reply-To: <20514@nixpkgs.nixlore.dev>
References: <20514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20514#issuecomment-261681410
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it sounds like I had the same problem: it didn't produce an `$out/Applications` folder or put anything in it. The configure step _does_ call `./configure` with Mac-specific flags (`--with-mac` and `--enable-mac-app=$$out/Applications`), but this doesn't seem to do the right thing.

I spent a few hours playing around with it yesterday, but couldn't figure out what the underlying problem was.
