From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Tue, 04 Sep 2018 20:00:14 +0000
Message-ID: <45890.c418498641@nixpkgs.nixlore.dev>
In-Reply-To: <45890@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#issuecomment-418498641
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have addressed all the issues that were brought up. I had to add a few new commits to fix `autobahn`'s tests with Python 2, and a commit to add a patch to `sqlalchemy_migrate` to make it compatible with Python 3.6 (I previously had this in an overlay and forgot about it).

@nand0p I kept you as the maintainer of the 1.x branches of `astroid` and `pylint`. Is this okay?

Buildbot just updated to 1.4.0, and its tests now pass for Python 2 and 3.
