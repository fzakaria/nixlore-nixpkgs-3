From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport "Improve composability of mkShell" to release-19.03
Date: Mon, 24 Jun 2019 21:56:43 +0000
Message-ID: <63718.c505197087@nixpkgs.nixlore.dev>
In-Reply-To: <63718@nixpkgs.nixlore.dev>
References: <63718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63718#issuecomment-505197087
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually expected `mkShell` to compose `shellHooks` like it composes build inputs (it's for shells after all) and got surprised when it didn't. So this could be considered a fix bringing `mkShell` to expected behaviour. However I know this is stretching it and I agree this has a risk of introducing a regression for someone relying on the old behaviour not adding more `shellHooks` to their nix-shell.

Shall I revert?
