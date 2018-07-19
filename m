From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Feature/no more haskell libs
Date: Thu, 19 Jul 2018 15:01:28 +0000
Message-ID: <43713.c406307756@nixpkgs.nixlore.dev>
In-Reply-To: <43713@nixpkgs.nixlore.dev>
References: <43713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43713#issuecomment-406307756
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's quite easy. We just replace the shell loop that collects all propagated dependencies by Nix code that does the same thing at evaluation time with lib.closePropagation. The Haskell builds don't need those packages in buildInputs. The only reason they are there is so to make them propagate as dependencies to other builds that use the package. We never relied on the fact that Nix sets up search paths and whatnot.

While I think this could be worth it in the long run- currently at least closePropagation is broken. It doesn't do the same things the setup.sh now does. We probably want to fix it in the long run but that makes this solution a little more difficult right now.
