From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php72Packages.apcu_bc: init at 1.0.4
Date: Wed, 14 Nov 2018 02:26:26 +0000
Message-ID: <49791.c438514253@nixpkgs.nixlore.dev>
In-Reply-To: <49791@nixpkgs.nixlore.dev>
References: <49791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49791#issuecomment-438514253
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gerschtli Looking through the log I see that 2 PHP unit tests failed:

FAILED TEST SUMMARY
---------------------------------------------------------------------
APC: Bug #59938 APCIterator fails with large user cache [[tests/apc54_018.phpt]](https://github.com/krakjoe/apcu/blob/master/tests/apc54_018.phpt)
APC: Bug #63224 error in __sleep whit reference to other classes [[tests/bug63224.phpt]](https://github.com/krakjoe/apcu/blob/master/tests/bug63224.phpt)

Seeing as these failed on php 7.1 version, I'm curious if the 7.2 would fail as well...
@GrahamcOfBorg build php72Packages.apcu php72Packages.apcu_bc
