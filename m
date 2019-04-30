From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tup: Let tup passthrough NIX_* env vars
Date: Tue, 30 Apr 2019 11:53:18 +0000
Message-ID: <60016.c487922677@nixpkgs.nixlore.dev>
In-Reply-To: <60016@nixpkgs.nixlore.dev>
References: <60016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60016#issuecomment-487922677
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc
> Does it make the patch acceptable for you if it only passed through `NIX_CFLAGS_COMPILE`, `NIX_LDFLAGS`, and `NIX_CC_WRAPPER_*_TARGET_HOST`?

It still has a wildcard variable. And what about some other possible required variables (like `NIX_HARDENING_ENABLE`)?

---

Another idea: concatenate all required variables into a special variable and passthrough this variable.
Pack them with something like line below, and then unpack them back from within tup (maybe inside `server_setenv()`), or from compiler wrapper script.

```
export NIX_TUP_ENV="$(env -0 | grep -z '^NIX_' | grep -zv '^NIX_TUP_ENV=' | sed -z 's:\\:\\\\:g; s:\n:\\n:g' | tr '\0' '\n')"
# one variable per line, newlines and backslashes are escaped
```

This way tup will rebuild whenever a variable with prefix `NIX_` is added, deleted, or updated.

---

Or maybe create an issue in the mainstream issue tracker?
