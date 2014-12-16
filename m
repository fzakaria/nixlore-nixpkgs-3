From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fail to build projects using eperl
Date: Tue, 16 Dec 2014 22:55:41 +0000
Message-ID: <5361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5361
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
In file included from eperl_perl5.c:38:0:
eperl_perl5.h:76:0: warning: "PL_defoutgv" redefined [enabled by default]
 #  define PL_defoutgv defoutgv
 ^
In file included from /nix/store/pxmj3a5lm13v9zqdclr18874r28iq606-perl-5.16.3/lib/perl5/5.16.3/x86_64-linux-thread-multi/CORE/perl.h:5038:0,
                 from eperl_perl5.h:43,
                 from eperl_perl5.c:38:
/nix/store/pxmj3a5lm13v9zqdclr18874r28iq606-perl-5.16.3/lib/perl5/5.16.3/x86_64-linux-thread-multi/CORE/embedvar.h:149:0: note: this is the location of the previous definition
 #define PL_defoutgv  (vTHX->Idefoutgv)
 ^
In file included from /nix/store/pxmj3a5lm13v9zqdclr18874r28iq606-perl-5.16.3/lib/perl5/5.16.3/x86_64-linux-thread-multi/CORE/perl.h:3436:0,
                 from eperl_perl5.h:43,
                 from eperl_perl5.c:38:
eperl_perl5.c: In function 'Perl5_ForceUnbufferedStdout':
eperl_perl5.h:76:23: error: 'defoutgv' undeclared (first use in this function)
 #  define PL_defoutgv defoutgv
```

The project in question is wml (http://thewml.org/). Bug in debian with patch: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=676263

Haven't tried the patch but basically avoids redefining that macro. Does it sound feasible @edolstra  ?

Does that sound feasible

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5361
