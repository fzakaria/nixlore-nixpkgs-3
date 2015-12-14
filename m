From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python buildPythonPackage: check and run correct test command
Date: Mon, 14 Dec 2015 20:53:28 +0000
Message-ID: <11715.c164556148@nixpkgs.nixlore.dev>
In-Reply-To: <11715@nixpkgs.nixlore.dev>
References: <11715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11715#issuecomment-164556148
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lancelotsix indeed, I was just about to write a note on that.
If you do invoke your test runner through `python setup.py test` and do something special before the test runner runs, then that is not done.
It's a good example, and it would indeed also be ugly if we have to set the `checkPhase` manually to `python setup.py test`. But how common is this? Actually, in your example I think the setup should be done by the test in the proper phase.
