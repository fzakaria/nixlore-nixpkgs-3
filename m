From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 2.4.0
Date: Mon, 26 Dec 2016 11:23:52 +0000
Message-ID: <21419.c269202120@nixpkgs.nixlore.dev>
In-Reply-To: <21419@nixpkgs.nixlore.dev>
References: <21419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21419#issuecomment-269202120
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running nox-review over night, I found a failure in bezel, which doesn't seem related to this change. Bezel uses `buildFHSUserEnv` which depends on Ruby for FFI via Fiddle. This in turn tries to mount /sys to a build dir, which only works as root. That seems related to https://github.com/NixOS/nixpkgs/issues/19047 and isn't something I can fix.

Not sure how to skip this package in nox-review.
