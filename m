From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: always pass --build, --host to configure
Date: Tue, 24 May 2022 22:32:31 +0000
Message-ID: <87909.c1136492131@nixpkgs.nixlore.dev>
In-Reply-To: <87909@nixpkgs.nixlore.dev>
References: <87909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87909#issuecomment-1136492131
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openldap build keeps failing with

```
error: builder for '/nix/store/hman6i2czbssbarpm3b3bg1zlakzfcpl-openldap-2.6.2.drv' failed with exit code 2;
       last 10 log lines:
       > Comparing retrieved entries from server 1 and server 3...
       > Comparing retrieved entries from server 1 and server 4...
       > test failed - server 1 and server 4 databases differ
       > >>>>> 00:10:12 Failed   test063-delta-multiprovider for mdb after 35 seconds
       > (exit 1)
       > make[2]: *** [Makefile:320: mdb-yes] Error 1
       > make[2]: Leaving directory '/build/openldap-2.6.2/tests'
       > make[1]: *** [Makefile:287: test] Error 2
       > make[1]: Leaving directory '/build/openldap-2.6.2/tests'
       > make: *** [Makefile:298: test] Error 2
       For full logs, run 'nix log /nix/store/hman6i2czbssbarpm3b3bg1zlakzfcpl-openldap-2.6.2.drv'.
```

but making the thing @Mindavi added unconditional maybe fixed it (or it was a load dependent issue )



im currently building wine
