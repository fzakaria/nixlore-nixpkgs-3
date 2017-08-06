From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildenv: read propagated-user-env-packages line-by-line
Date: Sun, 06 Aug 2017 02:14:07 +0000
Message-ID: <27427.c320481100@nixpkgs.nixlore.dev>
In-Reply-To: <27427@nixpkgs.nixlore.dev>
References: <27427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-320481100
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noting here that both b087618a and f6f40e3f were nominal reverts of 3cb745d5a69018829ac15f7d5a508135f6bda123.  They were merged in https://github.com/NixOS/nixpkgs/commit/9be40841ea4251a09ae7a1023abc1b6d191f61bb, where the approach of f6f40e3f was taken.  So the net result on both `master` and `staging` currently is not an exact revert of 3cb745d5a69018829ac15f7d5a508135f6bda123.

I'm not familiar enough with nix to really say whether that matters.

However, I'm in the process of building a nix expr for OpenJDK 9 over in #27194, and need to know whether I should be using `echo -n` or `printWords` in my `9.nix`, which is a copy of `8.nix`.  Thanks!
