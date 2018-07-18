From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Wed, 18 Jul 2018 01:15:03 +0000
Message-ID: <43559.c405777379@nixpkgs.nixlore.dev>
In-Reply-To: <43559@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#issuecomment-405777379
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in the process of breaking this up into a few smaller PRs.

@peti, I agree that haskell lirbaries should not be in `buildInputs`, I do not agree about C libraries though. There is some reasonable expectancy that libraries can be found in the default search paths.

@domenkozar the primary motivation for this change was to make cross compiling to windows work. That it resolves the issue on macOS is just a side effect :-)

@matthewbauer I would really hope that not much depends on `$out/lib/package.conf.d` except for in-flight stuff from the builder. After all we carefully construct custom package dbs for setup and build already.
