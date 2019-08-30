From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quassel: Fix use of `mkDerivation`
Date: Fri, 30 Aug 2019 15:40:05 +0000
Message-ID: <67746.c526648968@nixpkgs.nixlore.dev>
In-Reply-To: <67746@nixpkgs.nixlore.dev>
References: <67746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67746#issuecomment-526648968
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's already a wrapProgram call happening in `preFixup` which will prevent the client from being wrapped.

```
lib.optionalString buildClient ''
  wrapProgram "$out/bin/quassel${lib.optionalString client "client"}" \
    --prefix GIO_EXTRA_MODULES : "${dconf}/lib/gio/modules"
'';
```

Interesting that it needs `dconf`, we could add this to `qtWrapperArgs`.
