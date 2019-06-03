From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a libpq package
Date: Mon, 03 Jun 2019 08:07:37 +0000
Message-ID: <61580.c498156009@nixpkgs.nixlore.dev>
In-Reply-To: <61580@nixpkgs.nixlore.dev>
References: <61580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-498156009
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can think of another good reason of splitting `postgresql` and `postgresql_lib`. Currently we have `postgres = postgresql96`, and we can't bump it because it will bump server version for those, who use `postgresql` as server. Well... we can bump it, but that will be breaking change for many (last time I've checked there were tens of direct pg server usages through `postgresql`)...

If we could have `postgresql_lib` as separate top-level attribute, we could bump it's major version every year, as `libpq` has backwards compat. Is there any need for libpq9.6 when we already have libpq11?
