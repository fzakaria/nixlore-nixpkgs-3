From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable most VM tests
Date: Thu, 13 Feb 2020 23:10:53 +0000
Message-ID: <80036.c586017575@nixpkgs.nixlore.dev>
In-Reply-To: <80036@nixpkgs.nixlore.dev>
References: <80036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80036#issuecomment-586017575
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really think simply disabling tests is the right way forward here. Also, having test in `all-tests.nix` (and in `nixosTest.*`) makes them discoverable.

It surely might ease some of the memory consumption issues we're currently facing, but having those tests around, and having most of the "stable ones" included in the tested jobset, and in this ensuring the features described there don't suddenly break is a very nice property we should not give up.

I'd really prefer if we could teach hydra to evaluate parts of that individually, as proposed in https://github.com/NixOS/hydra/issues/715.
