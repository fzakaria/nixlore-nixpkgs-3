From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: http-parser doesn't build with sandbox enabled
Date: Mon, 28 Sep 2015 05:21:39 +0000
Message-ID: <10091.c143643174@nixpkgs.nixlore.dev>
In-Reply-To: <10091@nixpkgs.nixlore.dev>
References: <10091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10091#issuecomment-143643174
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`__extraImpureHostDeps` has no effect, but `__impureHostDeps` gives

```
building path(s) ‘/nix/store/vb5xg0im9nym08b15fab36dbcyn3ii2w-http-parser-2.5.0’
error: derivation '/nix/store/7lcgphrkmi6cmdcy9wg2imwqjnl9ivxs-http-parser-2.5.0.drv' requested impure path ‘/usr/sbin/sysctl’, but it was not in allowed-impure-host-deps (‘/System/Library /usr/lib /dev /bin/sh’)
```
