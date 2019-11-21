From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git fails to build on darwin
Date: Thu, 21 Nov 2019 01:32:53 +0000
Message-ID: <73806.c556784636@nixpkgs.nixlore.dev>
In-Reply-To: <73806@nixpkgs.nixlore.dev>
References: <73806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73806#issuecomment-556784636
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

example hydra log: https://hydra.nixos.org/build/107027718/nixlog/1

culprit failing tests:
```
t7816-grep-binary-pattern.sh ....................... 
not ok 54 - LC_ALL='C' git grep -P -f f -i 'Æ<NUL>[Ð]' a
not ok 57 - LC_ALL='C' git grep -P -f f -i '[Æ]<NUL>Ð' a
not ok 60 - LC_ALL='C' git grep -P -f f -i '[Æ]<NUL>ð' a
not ok 63 - LC_ALL='C' git grep -P -f f -i 'Æ<NUL>Ð' a
Dubious, test returned 1 (wstat 256, 0x100)
Failed 4/145 subtests 
        (less 48 skipped subtests: 93 okay)
```
