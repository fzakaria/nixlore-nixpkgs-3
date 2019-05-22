From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Wed, 22 May 2019 18:37:57 +0000
Message-ID: <50618.c494915933@nixpkgs.nixlore.dev>
In-Reply-To: <50618@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#issuecomment-494915933
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is already an effort for removing such permission scripts in favor of `systemd.tmpfiles` by @aanderse in https://github.com/NixOS/nixpkgs/pull/56265, so I'd rather have that in this PR as well. `systemd.tmpfiles` is very much in the spirit of NixOS in that it's declarative and not stateful. Look at the changes in that PR to see how permission scripts translate to `systemd.tmpfiles` (or read `man tmpfiles.d`).
