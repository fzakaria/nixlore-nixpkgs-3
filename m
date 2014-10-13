From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added the dlib machine learning library.
Date: Mon, 13 Oct 2014 10:51:13 +0000
Message-ID: <4408.c58875364@nixpkgs.nixlore.dev>
In-Reply-To: <4408@nixpkgs.nixlore.dev>
References: <4408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4408#issuecomment-58875364
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't restrict the set of `meta.platforms` unless the package is _known_ not to work one some of them. Preventing users from building a package on, say Darwin, just because no-one tested the build is way overkill and has caused plenty trouble in the past, because people get an intimidating error message although the package _would_ compile just fine if we wouldn't prevent them from doing it.

I would restrict `meta.hydraPlatforms` to Linux, though, so that Hydra doesn't try to build this package on FreeBSD and whatnot.
