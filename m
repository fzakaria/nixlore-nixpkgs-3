From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc-2.18 should not look up /etc/ld.so.preload
Date: Wed, 19 Feb 2014 15:12:19 +0000
Message-ID: <1788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1788
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed nix on top of a linux system which has /etc/ld.so.preload. It produces some errors like 

```
ERROR: ld.so: object '/$LIB/snoopy.so' from /etc/ld.so.preload cannot be preloaded: ignored.
```

although binary seems to work (with those annoying error messages whenever it loads dynamic libraries)

I made a patch for this. With this patch, ld.so will not lookup system ld.so.preload:
eb6b433a35fd183bdfb5594799c7e440ab32293c

BTW, since this is a stdenv change, I do not know what is the best way to make a pull request for this. Can I make it against master branch or do we have some rule for this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1788
