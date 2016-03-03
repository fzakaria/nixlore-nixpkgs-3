From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taktuk: init at 3.7.5
Date: Thu, 03 Mar 2016 20:12:17 +0000
Message-ID: <13656.c191942222@nixpkgs.nixlore.dev>
In-Reply-To: <13656@nixpkgs.nixlore.dev>
References: <13656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13656#issuecomment-191942222
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fail to build it locally

```
…
mkdir -p Perl-Module/lib/
cat DISCLAIMER >Perl-Module/lib/TakTuk.pm
./taktuk -p TakTuk >>Perl-Module/lib/TakTuk.pm
/nix/store/pnc8xc1dh3cy4migfipfmzy3ad7snz99-bash-4.3-p42/bin/bash: ./taktuk: /usr/bin/perl: bad interpreter: No such file or directory
Makefile:1009: recipe for target 'Perl-Module/lib/TakTuk.pm' failed
make[1]: *** [Perl-Module/lib/TakTuk.pm] Error 126
make[1]: Leaving directory '/tmp/nix-build-taktuk-3.7.5.drv-0/taktuk-3.7.5'
Makefile:509: recipe for target 'all-recursive' failed
make: *** [all-recursive] Error 1
builder for ‘/nix/store/g5gbljdgj2vwvb23ihab8fy1xzghqxc7-taktuk-3.7.5.drv’ failed with exit code 2
error: build of ‘/nix/store/g5gbljdgj2vwvb23ihab8fy1xzghqxc7-taktuk-3.7.5.drv’ failed
```

Maybe you should add `perl` to the `buildInputs` and add something like `substituteInPlace taktuk --replace "/usr/bin/perl" "${perl}/bin/perl"` in the `patchPhase` ?
