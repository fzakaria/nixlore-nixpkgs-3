From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Wed, 18 Jul 2018 07:58:45 +0000
Message-ID: <43559.c405844388@nixpkgs.nixlore.dev>
In-Reply-To: <43559@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#issuecomment-405844388
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angerman,

> I agree that haskell lirbaries should not be in `buildInputs`, I do not agree about C libraries though. There is some reasonable expectancy that libraries can be found in the default search paths.

the problem is that Cabal must record the `-I` and `-L` flags required to link the C library into the package's config file, because without that information other packages that try to use the code will fail to compile and/or link. To accomplish that, all those paths must be registered during the configure stage with `--extra-{include,lib}-dirs`. If you do that, then the ability to find those files without giving any explicit search paths -- which `buildInputs` provides -- is unnecessary and arguably even counter-productive.
