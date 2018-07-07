From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkShell: add builder
Date: Sat, 07 Jul 2018 14:34:21 +0000
Message-ID: <30975.c403219827@nixpkgs.nixlore.dev>
In-Reply-To: <30975@nixpkgs.nixlore.dev>
References: <30975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30975#issuecomment-403219827
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a satisfying answer and would be interested in figuring this out. Aside from changing the `PATH` it's going to be hard to prove that two shells are going to compose nicely and that the application is commutative.

One idea is to require each environment to provide a function that takes the project root as an argument. Eg: `nodePackage.shellHook` could be executed to be setup for the `$PWD/frontend`. But then it doesn't work if there are two nodejs projects in the same repo.

For now I just use `mkShell` to pull project-global dependencies like deployment tooling and when the $language build tools can just be imported into the `PATH` and knows how to do the right thing based on `$PWD` alone. And if necessary I compose the things by hand by writing my own `shellHook`. It's more work but also creates less surprises in the event of a `nixpkgs` update.
