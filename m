From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_[20.03]_inkscape:_0.92.4_=E2=86=92_0.92.5?=
Date: Wed, 13 May 2020 03:16:45 +0000
Message-ID: <86952.c627719612@nixpkgs.nixlore.dev>
In-Reply-To: <86952@nixpkgs.nixlore.dev>
References: <86952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86952#issuecomment-627719612
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is partly matter of opinion. We are not as strict as e.g. Ubuntu, for example we sometimes allow not-so-minor updates in leaf packages when they are broken (e.g. depend on an online service that changed API), but if the old it might be not worth the risk backporting – it might break users or even other packages.

Thankfully, I do not think this release includes the new CLI api that broke everything (#68930) but it still switched from Python 2 to Python 3. As such, it might be potentially breaking for users that have extra Inkscape extensions installed. For that reason, I think it is unsuitable for backporting into a stable release.

But maybe you can convince a release manager that the breakage is unlikely and the benefits are super neat.
