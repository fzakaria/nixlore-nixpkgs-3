From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexyl: 0.4.0 -> 0.5.0
Date: Sat, 13 Apr 2019 23:14:31 +0000
Message-ID: <59413.c482897393@nixpkgs.nixlore.dev>
In-Reply-To: <59413@nixpkgs.nixlore.dev>
References: <59413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59413#issuecomment-482897393
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds just fine on Darwin.

I don't understand why ofBorg failed to build this on Darwin. Checking the log I see

``` /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools/bin/mkdir -p '/nix/store/c5bf6pj9hhf0n5yn8i3h7fg87n8rwcay-curl-7.64.0-man/share/man/man1'
mkdir: cannot create directory '/nix/store/c5bf6pj9hhf0n5yn8i3h7fg87n8rwcay-curl-7.64.0-man/share/man/man1': File exists
make[4]: *** [Makefile:552: install-man1] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-curl-7.64.0.drv-0/curl-7.64.0/docs'
make[3]: *** [Makefile:765: install-am] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-curl-7.64.0.drv-0/curl-7.64.0/docs'
make[2]: *** [Makefile:601: install-recursive] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-curl-7.64.0.drv-0/curl-7.64.0/docs'
make[1]: *** [Makefile:1958: install-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-curl-7.64.0.drv-0/curl-7.64.0/src'
make: *** [Makefile:920: install-recursive] Error 1
builder for '/nix/store/r0hxp7cyqaf4p48l1k1784hfpv7ccy8k-curl-7.64.0.drv' failed with exit code 2
```

ofBorg has had issues with Rust packages in the past due to sandboxing but it was a different error. This one, where it can't install a curl manpage because the file already exists, is mysterious.
