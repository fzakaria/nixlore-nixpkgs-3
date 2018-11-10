From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Sat, 10 Nov 2018 03:35:30 +0000
Message-ID: <49676.c437555145@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#issuecomment-437555145
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I suspect that tensorflow seems to have caused the issue locally. Removing it from the list of check inputs starts at least the test suite.

However, the PyPI source archive doesn't ship the tests, so now we can do two things:

* Use `fetchFromGitHub` instead and get the tests running
* Simply add `doCheck = false;` (several python modules do this)

Except for that issue, the PR is looking good now and should be ready to merge :)
