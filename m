From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rrdtool: RRDs package not visible to buildPerlPackage rule
Date: Wed, 03 Feb 2016 13:51:17 +0000
Message-ID: <12801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12801
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to add RRD::Simple. However, given a definition like this:

```
  RRDSimple = buildPerlPackage {
    name = "RRD-Simple-1.44";
    src = fetchurl {
      url = mirror://cpan/authors/id/N/NI/NICOLAW/RRD-Simple-1.44.tar.gz;
      sha256 = "6ddda37bc49adeeb2ccc89d0ef320ea2f3287799fa4186ba9a54d2124efb473f";
    };
    propagatedBuildInputs = [ pkgs.rrdtool ];
    meta = {
      description = "Simple interface to create and store data in RRD files";
      license = [ stdenv.lib.licenses.asl20 ];
    };
  };
```

...the build output looks like this. Notice the lack of RRDs.

```
building path(s) ‘/nix/store/yzwfqp8mylkf8fsih361a5v0cyc681lb-perl-RRD-Simple-1.44’
unpacking sources
unpacking source archive /nix/store/hfcy7g0v2ri8fs3jzmygws23fwcp840s-RRD-Simple-1.44.tar.gz
source root is RRD-Simple-1.44
setting SOURCE_DATE_EPOCH to timestamp 1201199150 of file RRD-Simple-1.44/t/answers.pl
patching sources
configuring
patching ./examples/df.pl...
patching ./examples/processes.pl...
patching ./examples/rrd-server/cgi-bin/devel/rrd-export.cgi...
patching ./examples/rrd-server/cgi-bin/rrd-browse.cgi...
patching ./examples/rrd-server/cgi-bin/rrd-server.cgi...
patching ./examples/rrd-server/bin/rrd-server.pl...
patching ./examples/rrd-server/bin/snmp.sh...
patching ./examples/rrd-server/bin/rrd-client.pl...
patching ./examples/rrd-server/bin/spider.sh...
patching ./examples/rrd-server/bin/rrd-client-infrant.pl...
patching ./examples/rrd-server/bin/rrd-client-mta-traffic.pl...
patching ./examples/rrd-server/bin/rrd-client-switches.pl...
patching ./examples/rrd-server/bin/rrd-client-nagios-perfdata.pl...
patching ./examples/loadavg.pl...
patching ./examples/mod_perl.pl...
patching ./examples/statlogs.pl...
patching ./examples/graph.pl...
patching ./examples/iostat.pl...
patching ./examples/network.pl...
patching ./examples/graph2.pl...
patching ./examples/hddtemp.pl...
patching ./examples/ColloquyBotLogParser.pl...
patching ./examples/foo.pl...
patching ./examples/meminfo.pl...
patching ./examples/vmstat.pl...
patching ./examples/ApacheAccessLogActivity.pl...
# running Build.PL --prefix /nix/store/yzwfqp8mylkf8fsih361a5v0cyc681lb-perl-RRD-Simple-1.44 --installdirs site
Checking prerequisites...
  requires:
    !  RRDs is not installed
  recommends:
    *  Test::Deep is not installed
    *  Test::Pod is not installed
    *  Test::Pod::Coverage is not installed

ERRORS/WARNINGS FOUND IN PREREQUISITES.  You may wish to install the versions
of the modules indicated above before proceeding with this installation

Run 'Build installdeps' to install missing prerequisites.

Created MYMETA.yml and MYMETA.json
Creating new 'Build' script for 'RRD-Simple' version '1.44'
no configure script, doing nothing
building
make flags: SHELL=/nix/store/pnc8xc1dh3cy4migfipfmzy3ad7snz99-bash-4.3-p42/bin/bash    
/nix/store/s5hmy8kv1w151a1z4wy57csla3c11jr9-perl-5.20.3/bin/perl Build --makefile_env_macros 1
Module::Build will be removed from the Perl core distribution in the next major release. Please install it from CPAN. It is being used at Build, line 41.
Building RRD-Simple
running tests
check flags: SHELL=/nix/store/pnc8xc1dh3cy4migfipfmzy3ad7snz99-bash-4.3-p42/bin/bash    
/nix/store/s5hmy8kv1w151a1z4wy57csla3c11jr9-perl-5.20.3/bin/perl Build --makefile_env_macros 1 test
Module::Build will be removed from the Perl core distribution in the next major release. Please install it from CPAN. It is being used at Build, line 41.
t/10pod.t .......................... skipped: Test::Pod 1.00 required for testing POD
t/11pod_coverage.t ................. skipped: Test::Pod::Coverage 1.00 required for testing POD Coverage
t/20compile.t ...................... skipped: RRDs.pm *MUST* be installed!
t/21synopsis.t ..................... skipped: RRDs.pm *MUST* be installed!
t/21synopsis_old.t ................. skipped: RRDs.pm *MUST* be installed!
t/22last_value.t ................... skipped: RRDs.pm *MUST* be installed!
t/23graph.t ........................ skipped: RRDs.pm *MUST* be installed!
t/24retention_period.t ............. skipped: RRDs.pm *MUST* be installed!
t/25info.t ......................... skipped: RRDs.pm *MUST* be installed!
t/26add_source.t ................... skipped: RRDs *MUST* be installed!
t/27rename_source.t ................ skipped: RRDs.pm *MUST* be installed!
t/28heartbeat.t .................... skipped: RRDs.pm *MUST* be installed!
t/29on_missing_ds.t ................ skipped: RRDs *MUST* be installed!
t/30assume_rrd_filename.t .......... skipped: RRDs.pm *MUST* be installed!
t/31create_assume_rrd_filename.t ... skipped: RRDs.pm *MUST* be installed!
t/32exported_function_interface.t .. skipped: RRDs.pm *MUST* be installed!
t/33correct_spelling.t ............. skipped: RRDs.pm *MUST* be installed!
t/34populate_test_data.t ........... skipped: RRDs.pm *MUST* be installed!
t/35average_hrule.t ................ skipped: RRDs.pm *MUST* be installed!
t/36no_sources.t ................... skipped: RRDs.pm *MUST* be installed!
Files=20, Tests=0,  1 wallclock secs ( 0.04 usr  0.02 sys +  0.25 cusr  0.02 csys =  0.33 CPU)
Result: NOTESTS
installing
install flags: pure_install SHELL=/nix/store/pnc8xc1dh3cy4migfipfmzy3ad7snz99-bash-4.3-p42/bin/bash    
/nix/store/s5hmy8kv1w151a1z4wy57csla3c11jr9-perl-5.20.3/bin/perl Build --makefile_env_macros 1 pure_install
Module::Build will be removed from the Perl core distribution in the next major release. Please install it from CPAN. It is being used at Build, line 41.
Building RRD-Simple
Installing /nix/store/yzwfqp8mylkf8fsih361a5v0cyc681lb-perl-RRD-Simple-1.44/lib/perl5/site_perl/5.20.3/RRD/Simple.pm
Installing /nix/store/yzwfqp8mylkf8fsih361a5v0cyc681lb-perl-RRD-Simple-1.44/lib/perl5/site_perl/5.20.3/RRD/Simple/Examples.pod
Installing /nix/store/yzwfqp8mylkf8fsih361a5v0cyc681lb-perl-RRD-Simple-1.44/share/man/man3/RRD::Simple.3
Installing /nix/store/yzwfqp8mylkf8fsih361a5v0cyc681lb-perl-RRD-Simple-1.44/share/man/man3/RRD::Simple::Examples.3
post-installation fixup
patching ELF executables and libraries in /nix/store/yzwfqp8mylkf8fsih361a5v0cyc681lb-perl-RRD-Simple-1.44
gzipping man pages in /nix/store/yzwfqp8mylkf8fsih361a5v0cyc681lb-perl-RRD-Simple-1.44
stripping (with flags -S) in /nix/store/yzwfqp8mylkf8fsih361a5v0cyc681lb-perl-RRD-Simple-1.44/lib 
strip:/nix/store/yzwfqp8mylkf8fsih361a5v0cyc681lb-perl-RRD-Simple-1.44/lib/perl5/site_perl/5.20.3/x86_64-linux-thread-multi/auto/RRD/Simple/.packlist: File format not recognized
strip:/nix/store/yzwfqp8mylkf8fsih361a5v0cyc681lb-perl-RRD-Simple-1.44/lib/perl5/site_perl/5.20.3/RRD/Simple.pm: File format not recognized
strip:/nix/store/yzwfqp8mylkf8fsih361a5v0cyc681lb-perl-RRD-Simple-1.44/lib/perl5/site_perl/5.20.3/RRD/Simple/Examples.pod: File format not recognized
patching script interpreter paths in /nix/store/yzwfqp8mylkf8fsih361a5v0cyc681lb-perl-RRD-Simple-1.44
building path(s) ‘/nix/store/9vah096hr0pzb6crw8l5hf8phhj9gkrb-user-environment’
created 2107 symlinks in user environment
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12801
