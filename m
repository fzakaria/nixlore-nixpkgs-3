From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python buildPythonPackage: check and run correct test command
Date: Mon, 14 Dec 2015 21:43:58 +0000
Message-ID: <11715.c164569157@nixpkgs.nixlore.dev>
In-Reply-To: <11715@nixpkgs.nixlore.dev>
References: <11715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11715#issuecomment-164569157
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, so we either
1. try and find out how common this is before merging, 
2. or we find out when we encounter it and it causes problems

The latter we might be able to find out by doing a full rebuild.

Most packages that have `pytest` as `buildInput` don't set the `checkPhase` but do succeed building.
This can mean I think two things:
1. in their `setup.py` they call their test suite properly.
2. the wrong directory is called, no tests are found, and the `checkPhase` succeeds.

I just randomly checked the source of a couple of packages, and quite often I've encountered also the 
`test_suite` argument to `setup`.

So actually I'm thinking now of closing this PR and keeping it the way it was.

cc @domenkozar @garbas
