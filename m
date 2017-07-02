From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-copy-closure has a hidden dependency on ssh
Date: Sun, 02 Jul 2017 09:05:43 +0000
Message-ID: <26973.c312479488@nixpkgs.nixlore.dev>
In-Reply-To: <26973@nixpkgs.nixlore.dev>
References: <26973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26973#issuecomment-312479488
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the comparison, but this kind of solution is very contrary to the purpose of nix, and IMHO should only be used in cases like `parted` where it would be too complicated to add all the optional dependencies to the nixpkgs package.
Here, I don't see why adding an optional dependency on openssh would be too hard.

Also, I forgot to mention but `nixos-rebuild` fails to work when used with both --build-host and --target-host because of this missing dependency.
