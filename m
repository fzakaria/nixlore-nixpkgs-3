From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stan: fix build by not running tests with nonexistent /usr/bin/python
Date: Mon, 06 Jun 2016 16:05:29 +0000
Message-ID: <15968.c224005534@nixpkgs.nixlore.dev>
In-Reply-To: <15968@nixpkgs.nixlore.dev>
References: <15968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15968#issuecomment-224005534
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Travis build is failing because of disk space issues.

As I mentioned, there are still some minor issues.  The author defined a `stan` script to work around some of `cmdstan`'s weird directory conventions, but this calls `make` which in general isn't installed.  The test suite still passes on my machine, though, so I'll leave this for another PR.
