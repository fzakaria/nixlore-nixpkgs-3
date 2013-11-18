From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix haskell-language-ecmasrcript
Date: Mon, 18 Nov 2013 10:54:08 +0000
Message-ID: <1214.c28689062@nixpkgs.nixlore.dev>
In-Reply-To: <1214@nixpkgs.nixlore.dev>
References: <1214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1214#issuecomment-28689062
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am worried that hard-coding the version of `QuickCheck` in this package will cause conflicts when other libraries (or programs) link this library together with the version of `QuickCheck` that's used by default. If it's okay with you, then I would prefer to add `jailbreak = true` to fix the build of the package for now. I've opened https://github.com/jswebtools/language-ecmascript/issues/49 to notify the author of the issue.

The test suite failures are reported at https://github.com/jswebtools/language-ecmascript/issues/7.
