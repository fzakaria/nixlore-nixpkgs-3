From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build working standalone executables using racket
Date: Wed, 13 Dec 2017 17:49:38 +0000
Message-ID: <11698.c351468997@nixpkgs.nixlore.dev>
In-Reply-To: <11698@nixpkgs.nixlore.dev>
References: <11698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11698#issuecomment-351468997
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still reproducible with Racket 6.11.

Workaround by @geistesk works for trivial examples, but not for actual GUIs:

```
$ cat hello.rkt 
#lang racket/gui

(define f (new frame% [label "Guess"]))
(define n (random 5)) (send f show #t)

(define ((check i) btn evt)
  (message-box "." (if (= i n) "Yes" "No")))

(for ([i (in-range 5)])
  (make-object button% (~a i) f (check i)))
$ raco exe --gui hello.rkt
$ ./hello 
ffi-lib: couldn't open "libglib-2.0.so.0" (libglib-2.0.so.0: cannot open shared object file: No such file or directory)
  context...:
   #%embedded:g2371:glib: [running body]
   #%embedded:g2340:pango: [traversing imports]
   #%embedded:g2327:font: [traversing imports]
   #%embedded:g2265:contract: [traversing imports]
   #%embedded:g2252:draw: [traversing imports]
   #%embedded:g2179:mred: [traversing imports]
   #%embedded:g2159:mred: [traversing imports]
   #%embedded:g2139:main: [traversing imports]
   #%embedded:g2119:base: [traversing imports]
   #%embedded:g143:gui: [traversing imports]
   #%mzc:hello: [traversing imports]
   loop
$ ldd hello
	linux-vdso.so.1 (0x00007ffc30915000)
	libgcc_s.so.1 => /nix/store/asz8g320r00flkzr1biyh83hr3faqxna-glibc-2.26-75/lib/libgcc_s.so.1 (0x00007fb1f30f9000)
	libpthread.so.0 => /nix/store/asz8g320r00flkzr1biyh83hr3faqxna-glibc-2.26-75/lib/libpthread.so.0 (0x00007fb1f2edb000)
	libc.so.6 => /nix/store/asz8g320r00flkzr1biyh83hr3faqxna-glibc-2.26-75/lib/libc.so.6 (0x00007fb1f2b28000)
	/nix/store/asz8g320r00flkzr1biyh83hr3faqxna-glibc-2.26-75/lib/ld-linux-x86-64.so.2 => /nix/store/asz8g320r00flkzr1biyh83hr3faqxna-glibc-2.26-75/lib64/ld-linux-x86-64.so.2 (0x00007fb1f330f000)
$ du -h hello
12M	hello
```
