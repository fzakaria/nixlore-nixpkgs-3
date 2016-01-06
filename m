From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/meta.xml: don't encourage users to add a meta.version attribute
Date: Wed, 06 Jan 2016 00:02:06 +0000
Message-ID: <12156.c169173642@nixpkgs.nixlore.dev>
In-Reply-To: <12156@nixpkgs.nixlore.dev>
References: <12156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12156#issuecomment-169173642
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor : I see that the commit removed `drv.meta.version` without adding `drv.version`. This is moving us further from the result you describe. I think that an optional version specification is more in spirit of `meta`, making an obligatory `version` parameter for `derivation` would also be fine. 

Leaving no `version` attribute and using derivation name parsing for building the source link seems to increase fragility. Especially after #12151. Given that `OpenSSL 1.0.2e` and `7f` are both existing pieces of software on the same planet, derivation name parsing is not likely to be completely safe.
