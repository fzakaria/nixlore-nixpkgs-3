From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktop-managers/xterm: Disable by default
Date: Fri, 06 Sep 2019 16:33:41 +0000
Message-ID: <67355.c528924301@nixpkgs.nixlore.dev>
In-Reply-To: <67355@nixpkgs.nixlore.dev>
References: <67355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67355#issuecomment-528924301
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean an option which the semantics are that it's for "hey :wave:, I just want to use a ~/.xsession".

Yes, that's basically it.

>(does this mean default the wrapper doesn't exec this?)

I'm thinking this could be an initial step into making the default wrapper not exec `~/.xsession`. Though, I don't think we have to remove that impure "feature" at first.

I'm wondering how we could deprecate the misfeature of launching the xsession script on other sessions in a user-friendly way. I'm thinking the most likely one is to use something akin to `xdialog` before `~/.xsession` is executed for non-xsession sessions, asking the user to switch to an xsession session.

This probably should be moved to a feature issue or something rather than hijacking this PR's comments :).
