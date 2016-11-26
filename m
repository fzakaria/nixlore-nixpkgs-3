From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs missing packages on macOS. "matches no derivations"
Date: Sat, 26 Nov 2016 16:56:21 +0000
Message-ID: <20737.c263073799@nixpkgs.nixlore.dev>
In-Reply-To: <20737@nixpkgs.nixlore.dev>
References: <20737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20737#issuecomment-263073799
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a package-by-package question.

Most packages have a set of platforms declared as supported. You can try `NIXPKGS_ALLOW_BROKEN=1 nix-env -iA gnuchess` to check whether it was an unlucky guess by the last person touching the platform set of the specific package not to add `darwin` or whether there are real problems with a specific package that need to be worked around.

When you find out, you can file specific complaints about specific packages. A pull request fixing a `darwin` build and not changing the `linux` hash has quite a large chance of acceptance…
