From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libnabo and libpointmatcher
Date: Thu, 22 Sep 2016 12:24:12 +0000
Message-ID: <18837.c248888705@nixpkgs.nixlore.dev>
In-Reply-To: <18837@nixpkgs.nixlore.dev>
References: <18837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18837#issuecomment-248888705
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also wanted to add checkPhase to libpointmatcher but doesn't use a make target but gtest script. Would that go into the pre- or the postHook?

Overriding `checkPhase` is the way to do this. Note that the check phase is disabled by default, so you also need to specify `doCheck = true`.

> by the way: The Tested using sandboxing link goes nowhere in the current manual.

The options page is generated from the latest release, afaik, so that link will stay broken until 16.09 is officially released. The option used to be called `useChroot` which is now just an alias. Please do test your builds with sandboxing enabled, it really helps weed out implicit dependencies and other packaging bugs. Note that if you're using `nix-daemon`, you must enable sandboxing via `nix.conf`.
