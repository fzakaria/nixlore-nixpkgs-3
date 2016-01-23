From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: packages require newer setuptools because of environment markers
Date: Sat, 23 Jan 2016 11:14:27 +0000
Message-ID: <12565.c174172057@nixpkgs.nixlore.dev>
In-Reply-To: <12565@nixpkgs.nixlore.dev>
References: <12565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12565#issuecomment-174172057
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem seems to be solved by undoing two upstream commits.
https://bitbucket.org/pypa/setuptools/commits/2a74388a933c629ef747941a83596213d8dd0827?at=18.3
https://bitbucket.org/pypa/setuptools/commits/53d34a922b37c58f2fd8a5e375d6227bdeac7d25?at=18.3

The upstream commits will execute tests, even if no test suite is provided.
