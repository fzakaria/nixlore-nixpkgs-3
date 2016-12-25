From: "psychomario" <psychomario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.voltron: init at 0.1.7
Date: Sun, 25 Dec 2016 21:03:21 +0000
Message-ID: <21398.c269137391@nixpkgs.nixlore.dev>
In-Reply-To: <21398@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398#issuecomment-269137391
X-GitHub-Login: psychomario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I think I've implemented all of your feedback, and I've rebuilt with Python27 and Python3{3,4,5,6} to verify nothing has broken.

A few of the packages have broken tests so the testing has been disabled, I'm not sure if this is Ok or not. I've opened an issue against `scruffington` to fix the tests failing every time after the first run if the tests are run as a new `nixbld` user. On a related note, is there a reason why the package building environment does not have a fresh /tmp? I saw a test failure in both `requests-unixsocket` and `blessed`, seen in my comment above keyed as '+'; is this a known Nix thing with a fix?
