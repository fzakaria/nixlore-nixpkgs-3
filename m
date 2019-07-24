From: "jurpeedurp" <jurpeedurp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSL Issues prevent Racket package installation
Date: Wed, 24 Jul 2019 16:03:52 +0000
Message-ID: <65337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65337
X-GitHub-Login: jurpeedurp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Cannot install a racket pkg because of ssl issues

**To Reproduce**
Steps to reproduce the behavior:
1. start a shell with the racket-minimal package
2. raco pkg install --auto beautiful-racket

**Expected behavior**
Package should be installed

**Additional context**
```
jurpeedurps-MacBook-Pro:banal-olive jurpeedurp$ raco pkg install --auto beautiful-racket
openssl: x509-root-sources: cert sources do not exist: "/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt", "/nix/store/p8mij6v6gnzz8hb3ksz49hnyf5l5ql1q-openssl-1.0.2s/etc/ssl/certs"; override using SSL_CERT_FILE, SSL_CERT_DIR
Resolving "beautiful-racket" via https://download.racket-lang.org/releases/7.3/catalog/
ssl-connect: connect failed (error:14090086:SSL routines:ssl3_get_server_certificate:certificate verify failed)
  context...:
   /nix/store/12bg2d16bw95g27gk52p385k9ha9gd6h-racket-minimal-7.3/share/racket/collects/openssl/mzssl.rkt:1472:8: loop
   /nix/store/12bg2d16bw95g27gk52p385k9ha9gd6h-racket-minimal-7.3/share/racket/collects/openssl/../racket/private/more-scheme.rkt:261:28
   /nix/store/12bg2d16bw95g27gk52p385k9ha9gd6h-racket-minimal-7.3/share/racket/collects/net/http-client.rkt:67:0: http-conn-open!10
   /nix/store/12bg2d16bw95g27gk52p385k9ha9gd6h-racket-minimal-7.3/share/racket/collects/net/http-client.rkt:272:0
   /nix/store/12bg2d16bw95g27gk52p385k9ha9gd6h-racket-minimal-7.3/share/racket/collects/racket/contract/private/arrow-val-first.rkt:430:3
   /nix/store/12bg2d16bw95g27gk52p385k9ha9gd6h-racket-minimal-7.3/share/racket/collects/net/url.rkt:195:0: http://getpost-impure-port
   /nix/store/12bg2d16bw95g27gk52p385k9ha9gd6h-racket-minimal-7.3/share/racket/collects/net/url.rkt:302:2: redirection-loop
   /nix/store/12bg2d16bw95g27gk52p385k9ha9gd6h-racket-minimal-7.3/share/racket/collects/racket/contract/private/arrow-val-first.rkt:430:3
   /nix/store/12bg2d16bw95g27gk52p385k9ha9gd6h-racket-minimal-7.3/share/racket/collects/pkg/private/network.rkt:59:3
   /nix/store/12bg2d16bw95g27gk52p385k9ha9gd6h-racket-minimal-7.3/share/racket/collects/pkg/private/catalog.rkt:218:0: read-from-server
   /nix/store/12bg2d16bw95g27gk52p385k9ha9gd6h-racket-minimal-7.3/share/racket/collects/pkg/private/catalog.rkt:138:9: for-loop
   /nix/store/12bg2d16bw95g27gk52p385k9ha9gd6h-racket-minimal-7.3/share/racket/collects/pkg/private/catalog.rkt:135:2: lookup-normally
   /nix/store/12bg2d16bw95g27gk52p385k9ha9gd6h-racket-minimal-7.3/share/racket/collects/pkg/private/../../racket/private/more-scheme.rkt:261:28
   /nix/store/12bg2d16bw95g27gk52p385k9ha9gd6h-racket-minimal-7.3/share/racket/collects/pkg/private/prefetch.rkt:128:2
   /nix/store/12bg2d16bw95g27gk52p385k9ha9gd6h-racket-minimal-7.3/share/racket/collects/pkg/private/catalog.rkt:132:0: package-catalog-lookup9
   /nix/store/12bg2d16bw95g27gk52p385k9ha9gd6h-racket-minimal-7.3/share/racket/collects/pkg/private/catalog.rkt:200:0: package-catalog-lookup-source19
   ...

```

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.6.0, macOS 10.14.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(jurpeedurp): `"nixpkgs-19.09pre183693.baa75f0c25a"`
 - nixpkgs: `/Users/jurpeedurp/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65337
