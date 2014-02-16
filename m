From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appending text to the version of package to indicate a variation
Date: Sun, 16 Feb 2014 13:24:35 +0000
Message-ID: <1756.c35196556@nixpkgs.nixlore.dev>
In-Reply-To: <1756@nixpkgs.nixlore.dev>
References: <1756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1756#issuecomment-35196556
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that the current behavior is pretty good, actually. When I say `nix-env -i git`, I want Nix to pick up the full version, which is exactly what is happening right now.

If you want to install standard `git`, then it's possible to add a user-specific override that lowers the priority of the full version -- or it's possible to create a `buildEnv`which refers to its git version by attribute path. Personally, I believe that the case where people prefer `git` over `gitFull` is less common that the other way round, though.
