From: "fumieval" <fumieval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Thu, 08 Dec 2022 01:25:51 +0000
Message-ID: <6227.c1341842735@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-1341842735
X-GitHub-Login: fumieval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been bitten by this issue, due to webpack CLI's `/usr/bin/env node` in which `patchShebangs` does not affect. I took a really long time to figure this out so I'd like to leave a comment at least. Here is my workaround:

```
    sed -i -e "s|#!/usr/bin/env node|#! ${pkgs.nodejs}/bin/node|" /build/frontend/node_modules/.bin/webpack
```
