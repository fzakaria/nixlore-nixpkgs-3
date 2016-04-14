From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5's new build hook breaks popular qmake pattern
Date: Thu, 14 Apr 2016 11:04:49 +0000
Message-ID: <14670.c209881157@nixpkgs.nixlore.dev>
In-Reply-To: <14670@nixpkgs.nixlore.dev>
References: <14670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14670#issuecomment-209881157
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks a rather popular pattern of doing configurePhase = "qmake PREFIX=$out";. I think this is a good use case and we shouldn't break it.

This pattern should be discouraged; it makes it impossible to take advantage of the new multiple-outputs features. More generally, we should discourage overriding individual phases rather than writing a custom builder. Each phase does much more than call one command and overriding individual phases is likely to break things.

We should export a `qmakeConfigurePhase` from `qtbase` that calls all the pre- and post-hooks and encourage maintainers to do `configurePhase = qmakeConfigurePhase` instead.

> Why can't we add it earlier?

It has to be prefixed to `PATH` after everything else so that the local `qmake` binary is found before any others.

> I would have proposed a patch myself but I can't understand at which point envHooks are called -- there is no mention of them in setup.sh.

I don't remember where this is documented, but each of the `envHooks` is called once for every (transitive) dependency.
