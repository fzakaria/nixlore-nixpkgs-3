From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hhvm: 3.21 -> 3.23.2
Date: Sun, 10 Dec 2017 10:22:46 +0000
Message-ID: <32535.c350538328@nixpkgs.nixlore.dev>
In-Reply-To: <32535@nixpkgs.nixlore.dev>
References: <32535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32535#issuecomment-350538328
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build:
```
applying patch /nix/store/69m9nrbkx7v7pd6rh266i6jgl4hvn365-b506902af2b7c53de6d6c92491c2086472292004.patch
patching file hphp/util/locale-portability.h
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file hphp/util/locale-portability.h.rej
builder for ‘/nix/store/zss1hliighhzycd1nqpqn4pyvyyd1d3b-hhvm-3.23.drv’ failed with exit code 1
```

It seems that the second patch has been merged upstream and should not be applied again.
