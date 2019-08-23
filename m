From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: use wrapQtAppsHook to fix execution
Date: Fri, 23 Aug 2019 10:16:57 +0000
Message-ID: <66796.c524260095@nixpkgs.nixlore.dev>
In-Reply-To: <66796@nixpkgs.nixlore.dev>
References: <66796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66796#issuecomment-524260095
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If every Python package is going to start using this, then no: it is not the preferred solution and we need to actually solve the problem.

Okay, but how exactly?

I suppose doing this in a way consistent with the documented instructions means moving `pyqtwebengine` and similar pythonic bindings into Qt attrset so that `libsForQt5.callPackage` could resolve them. But then, `pyqtwebengine` and similar bindings are not actually a part of Qt, so I expect they would get out of sync with the rest of Qt (and between each other) and require specific older versions of Qt at least some of the time.

That is to say, in the general case, I don't see how this can be done in any other way except the way this PR does it or with the aforementioned worse alternatives.

I would happy to be proven wrong, though. Adding `passthru`s everywhere would be really ugly, I agree.
