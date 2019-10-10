From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioinflux: init at 0.9.0
Date: Thu, 10 Oct 2019 22:43:16 +0000
Message-ID: <70840.c540828791@nixpkgs.nixlore.dev>
In-Reply-To: <70840@nixpkgs.nixlore.dev>
References: <70840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70840#issuecomment-540828791
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things:

1. The tests for `aioinflux` don't actually run if you inspect the logs. I suspect their `setup.py` wasn't actually hooked up to a `pytest` test-runner. But when you set up a custom `checkPhase` to make them actually run you realize that they almost all use local networking and so won't work in the sandbox. So you may as well disable the tests and remove all those deps. :man_shrugging: 

2. You're pointing at the wrong github repo for `aioinflux`. It's actually at https://github.com/gusutabopb/aioinflux.
