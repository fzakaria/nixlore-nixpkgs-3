From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mle: 1.4.2 -> 1.4.3
Date: Tue, 17 Aug 2021 16:45:23 +0000
Message-ID: <80131.c900458583@nixpkgs.nixlore.dev>
In-Reply-To: <80131@nixpkgs.nixlore.dev>
References: <80131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80131#issuecomment-900458583
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adsr It looks like the problem is not with mle, but termbox is broken on darwin in some way (cc @fgaz):
```sh
$ otool -L result/lib/libtermbox.1.dylib
result/lib/libtermbox.1.dylib:
    libtermbox.1.dylib (compatibility version 0.0.0, current version 0.0.0)
    /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
```
The same issue with nimmm on darwin (uses termbox as well).
