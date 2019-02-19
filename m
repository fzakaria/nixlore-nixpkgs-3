From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: Fix build with LDAP
Date: Tue, 19 Feb 2019 18:27:31 +0000
Message-ID: <56058.c465252411@nixpkgs.nixlore.dev>
In-Reply-To: <56058@nixpkgs.nixlore.dev>
References: <56058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56058#issuecomment-465252411
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, log from my Hydra:
```
<3>gcc -o exim
<3>/nix/store/x1ppmzlkafk8p47bknfa116b34ljwhz5-binutils-2.30/bin/ld: lookups/lookups.a(ldap.o): undefined reference to symbol 'ber_pvt_opt_on'
<3>/nix/store/hdizpwklxl3145bkyyzi7ypv5ig4nqdn-openldap-2.4.46/lib/liblber-2.4.so.2: error adding symbols: DSO missing from command line
<3>collect2: error: ld returned 1 exit status
<3>make[1]: *** [Makefile:629: exim] Error 1
<3>make[1]: Leaving directory '/build/exim-4.91/build-Linux-x86_64'
<3>make: *** [Makefile:35: all] Error 2
<3>builder for '/nix/store/mjmq0n19w66yyzmal1vyqs8vyyckdg88-exim-4.91.drv' failed with exit code 2
```
