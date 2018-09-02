From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FreeOrion 0.4.7.1 -> 0.4.8
Date: Sun, 02 Sep 2018 14:01:29 +0000
Message-ID: <45943.c417932950@nixpkgs.nixlore.dev>
In-Reply-To: <45943@nixpkgs.nixlore.dev>
References: <45943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45943#issuecomment-417932950
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it only seems to contain 5 unimportant commits, you would need to change the version to `unstable-2018-09-01` to comply with the policy, and it would also make work for automated updaters harder, I would suggest to stay with stable version, it is preferred anyway.

Regarding `nix-prefetch-git`, I prefer TOFU system, where I change the first byte of the hash (0→1 or 1→0) and `nix-build` will tell me the correct hash. Or use `update-source-version` which does everything for me.
