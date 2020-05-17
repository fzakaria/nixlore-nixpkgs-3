From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: split name into pname/version for unstable packages
Date: Sun, 17 May 2020 22:27:51 +0000
Message-ID: <88023.c629870275@nixpkgs.nixlore.dev>
In-Reply-To: <88023@nixpkgs.nixlore.dev>
References: <88023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88023#issuecomment-629870275
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dislike including `-unstable` in the `pname` because it means changes that only touch the version of the software will change its `pname`, which seems to rather defeat the point of separating them out.

My preferred option would be as @eadwu said, just dropping the `-unstable` and using `version = "YYYY-MM-DD"`, but if I recall correctly `nix-env(1)` relies on it somehow?
