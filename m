From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv should have defaults for gemfile, lockfile and gemset
Date: Wed, 07 Sep 2016 04:46:30 +0000
Message-ID: <18384.c245173966@nixpkgs.nixlore.dev>
In-Reply-To: <18384@nixpkgs.nixlore.dev>
References: <18384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18384#issuecomment-245173966
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're correct. `./Gemfile` copies the file at that position in the file system hierarchy, relative to the expression. Using a string would require additional work to actually create the store paths, I expect you'd end up with the same amount of code, if not more (unless I'm thinking about it in a backwards way).

A common solution is to generate Nix expressions. Macros would make this kind of thing much easier.

I'm sure others with more experience in this area can chime in with ideas on how to do this, I have none.
