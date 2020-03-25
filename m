From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dipy: init at 1.1.1
Date: Wed, 25 Mar 2020 14:51:15 +0000
Message-ID: <83359.c603884173@nixpkgs.nixlore.dev>
In-Reply-To: <83359@nixpkgs.nixlore.dev>
References: <83359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83359#issuecomment-603884173
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue is that the recommended way of running tests, `dipy.test()`, seems to run `nose` (which is unfortunately in the closure for some reason even though not required by the package) and then this hangs in multiprocessing.
