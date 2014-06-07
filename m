From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add MacVim
Date: Sat, 07 Jun 2014 19:14:15 +0000
Message-ID: <2856.c45418599@nixpkgs.nixlore.dev>
In-Reply-To: <2856@nixpkgs.nixlore.dev>
References: <2856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2856#issuecomment-45418599
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just doubled checked: python, tcl and lua interfaces load, while ruby and perl fail. I find this interesting: perl is listed in the `otool -l` output, and yet it fails to load without twiddling with the rpaths:

```
          cmd LC_LOAD_DYLIB
      cmdsize 136
         name /nix/store/7bn2m7i6j8fmkvg4wwhjzp22ix822gkp-perl-5.16.3/lib/perl5/5.16.3/darwin-2level/CORE/libperl.dylib (offset 24)
```

I'm pretty lost.
