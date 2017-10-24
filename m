From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-httpd: 2.4.28 -> 2.4.29
Date: Tue, 24 Oct 2017 08:03:17 +0000
Message-ID: <30731.c338907982@nixpkgs.nixlore.dev>
In-Reply-To: <30731@nixpkgs.nixlore.dev>
References: <30731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30731#issuecomment-338907982
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [travis error](https://travis-ci.org/NixOS/nixpkgs/jobs/291657625#L8410) is weird and I get another error trying to build `perlPackages.ApacheTest`:

```
…
cp lib/Apache/TestConfigParrot.pm blib/lib/Apache/TestConfigParrot.pm
cp lib/Apache/TestPerlDB.pm blib/lib/Apache/TestPerlDB.pm
cp lib/Apache/Test5005compat.pm blib/lib/Apache/Test5005compat.pm
Manifying 15 pod documents
running tests
"/nix/store/raylbbdkg4yz21c44fwcv63bzvj7a1i1-perl-5.24.2/bin/perl" -Iblib/arch -Iblib/lib \
t/TEST  -clean
[warning] setting ulimit to allow core files
ulimit -c unlimited; /nix/store/raylbbdkg4yz21c44fwcv63bzvj7a1i1-perl-5.24.2/bin/perl /tmp/nix-build-perl-Apache-Test-1.40.drv-0/Apache-Test-1.40/t/TEST -clean
Use of uninitialized value $proto in socket at lib/Apache/TestServer.pm line 383.
make: *** [Makefile:973: test_clean] Error 2
builder for ‘/nix/store/9gw0rxighxfj18rmpkv45iaxad2h1ycl-perl-Apache-Test-1.40.drv’ failed with exit code 2
error: build of ‘/nix/store/9gw0rxighxfj18rmpkv45iaxad2h1ycl-perl-Apache-Test-1.40.drv’ failed
```
