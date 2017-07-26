From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Wed, 26 Jul 2017 17:15:52 +0000
Message-ID: <27657.c318121610@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-318121610
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestions!

When `cd` is successful, it records the previous directory in `$OLDPWD`, and `cd -` is equivalent to `cd "$OLDPWD"`. But I guess that `pushd` is more obvious, so I changed `cd` to `pushd`/`popd`.

Associative array `libs` may only contain entries that start with `lib` and end with `.so`, so `dotglob` which also matches files that start with `.` and `nullglob` that prevents expansion of `*` into `*` in an empty directory are not relevant.
