From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Fix #30902
Date: Wed, 07 Feb 2018 13:32:22 +0000
Message-ID: <34444.c363769463@nixpkgs.nixlore.dev>
In-Reply-To: <34444@nixpkgs.nixlore.dev>
References: <34444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34444#issuecomment-363769463
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note it complains of hitting limit re:heap sections, which appears to be ~8GB:
https://github.com/ivmai/bdwgc/blob/master/include/private/gc_priv.h#L1194 .

It "may" make sense to consider building against a boehmgc with large config enabled.
edit: noping :(.
