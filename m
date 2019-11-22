From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pgsidekick: init at unstable-2014-11-23
Date: Fri, 22 Nov 2019 13:22:32 +0000
Message-ID: <73720.c557529582@nixpkgs.nixlore.dev>
In-Reply-To: <73720@nixpkgs.nixlore.dev>
References: <73720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73720#issuecomment-557529582
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pgsidekick is built against whatever postgresql this package is called with, that will change in the future. Is there any caching mechanism for VM tests so they don't run again unless something changes?

I believe if you're on one rev of nixpkgs and you've built the test successfully it will return the cached output. It also seems you've forgotten to add your test to `all-tests.nix`, which should give it a job on hydra.
