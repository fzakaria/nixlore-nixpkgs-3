From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autoconf/m4 dependency error when using local nixpkgs
Date: Thu, 08 Nov 2018 03:23:34 +0000
Message-ID: <40782.c436860354@nixpkgs.nixlore.dev>
In-Reply-To: <40782@nixpkgs.nixlore.dev>
References: <40782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40782#issuecomment-436860354
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I dug into this in more detail in `nix-shell` and found that `m4` is failing one of the tests in the configure script. Specifically, it runs
```
echo "changequote(<,>)indir(<ifdef>,mac,bug)patsubst(a,\(b\)\|\(a\),)dnl" | m4 --trace=mac
```
The result of which is supposed to be empty (tested with `-z`) but seems to instead be a single byte with value 1, assuming I used printf correctly...
