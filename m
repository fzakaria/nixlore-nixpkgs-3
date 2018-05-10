From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to cross compile pkgs.gcc
Date: Thu, 10 May 2018 03:28:50 +0000
Message-ID: <25212.c387941266@nixpkgs.nixlore.dev>
In-Reply-To: <25212@nixpkgs.nixlore.dev>
References: <25212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25212#issuecomment-387941266
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like cc-wrapper's expression goes to the trouble to figure out what coreutils_bin should be but never actually uses it. Just tried doing the dumbest possible thing, replacing `mkdir` with `${coreutils_bin}/bin/mkdir` and it seems to work.
