From: "AlexLJordan" <AlexLJordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl's TermReadKey fails to cross compile to armv7
Date: Sun, 10 Feb 2019 11:24:57 +0000
Message-ID: <54510.c462124233@nixpkgs.nixlore.dev>
In-Reply-To: <54510@nixpkgs.nixlore.dev>
References: <54510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54510#issuecomment-462124233
X-GitHub-Login: AlexLJordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem with aarch64 right now. It's because as you can see here: 
```
chmod 755 blib/arch/auto/Term/ReadKey/ReadKey.so
  "/nix/store/22w1n5jkpqa5yy7ks45xfqg5ygl18nsl-perl-5.28.1-armv7l-unknown-linux-gnueabihf/bin/perl" "-Iblib/arch" "-Iblib/lib" ReadKey_pm.PL ReadKey.pm
  /nix/store/vs6d2fjkl4kb3jb7rwibsd76k9v2n4xy-bash-4.4-p23/bin/bash: /nix/store/22w1n5jkpqa5yy7ks45xfqg5ygl18nsl-perl-5.28.1-armv7l-unknown-linux-gnueabihf/bin/perl: cannot execute binary file: Exec format error
```
It tries to execute `/nix/store/.../bin/perl` which of course fails because this binary is compiled for aarch64 (or armv7 in your case) not our current system (`"x86_64-linux"`).

This is stopping me from compiling an aarch64 installation medium and I don't know how to fix this right now.
