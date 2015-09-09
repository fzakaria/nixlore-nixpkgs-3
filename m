From: "miah" <miah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl 'illegal mode string' Darwin
Date: Wed, 09 Sep 2015 01:35:05 +0000
Message-ID: <9737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9737
X-GitHub-Login: miah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build log: https://gist.github.com/miah/6aa9a52afe954106a2dd

```
patching script interpreter paths in /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8
find: -perm: /0100: illegal mode string
builder for ‘/nix/store/c7as6qpcysyl0s6820nzcjc0y9n9h3m9-zlib-1.2.8.drv’ failed with exit code 1
```

Unless I'm mistaken, `find` on Darwin doesn't support `/ form`. See: https://developer.apple.com/library/mac/documentation/Darwin/Reference/ManPages/man1/find.1.html vs http://linux.die.net/man/1/find

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9737
