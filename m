From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unclutter-xfixes: init at 1.2
Date: Wed, 17 Aug 2016 16:11:28 +0000
Message-ID: <17712.c240462758@nixpkgs.nixlore.dev>
In-Reply-To: <17712@nixpkgs.nixlore.dev>
References: <17712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17712#issuecomment-240462758
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I believe the tool should (in principle) work on any platform with X.

The Xcode build is failing because `gcc` is missing, but isn't `gcc` a part of Nixpkg's standard environment? Maybe it's actually `clang` that's provided on OS X?

In that case, maybe I would need to correct the upstream Makefile to inherit `CC` from the environment instead of assuming `gcc`...
