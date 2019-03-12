From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: elevate privileges when necessary
Date: Tue, 12 Mar 2019 23:05:15 +0000
Message-ID: <57333.c472214611@nixpkgs.nixlore.dev>
In-Reply-To: <57333@nixpkgs.nixlore.dev>
References: <57333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57333#issuecomment-472214611
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed the patch to better match https://github.com/NixOS/nixpkgs/issues/55802.

It requests elevated privileges for `switch`, `boot`, `test`, and `--upgrade`.

I was going to have it state something along the lines of "nixos-rebuild needs elevated privileges..." before asking for the sudo password, but this was confusing when sudo didn't need a password due to having recently run.
