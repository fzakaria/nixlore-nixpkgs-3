From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.NetServerSSPrefork: init at 0.06pre
Date: Wed, 14 Oct 2020 06:48:51 +0000
Message-ID: <56267.c708198280@nixpkgs.nixlore.dev>
In-Reply-To: <56267@nixpkgs.nixlore.dev>
References: <56267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56267#issuecomment-708198280
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't find any direct link between Net::Server:SS::PreFork on [CPAN](https://metacpan.org/pod/Net::Server::SS::PreFork) and the [GitHub](https://github.com/kazuho/p5-Net-Server-SS-PreFork/) repo in this PR, so did a quick review of the code differences between https://cpan.metacpan.org/authors/id/K/KA/KAZUHO/Net-Server-SS-PreFork-0.05.tar.gz and https://github.com/kazuho/p5-Net-Server-SS-PreFork/archive/5fccc0c270e25c65ef634304630af74b48807d21.zip.

Looks legit to me.

Diff for posterity included:
```
$ rm -r Net-Server-SS-PreFork-0.05/inc; diff -pru --new-file Net-Server-SS-PreFork-0.05 p5-Net-Server-SS-PreFork-5fccc0c270e25c65ef634304630af74b48807d21/
diff -pru --new-file Net-Server-SS-PreFork-0.05/lib/Net/Server/SS/PreFork.pm p5-Net-Server-SS-PreFork-5fccc0c270e25c65ef634304630af74b48807d21/lib/Net/Server/SS/PreFork.pm
--- Net-Server-SS-PreFork-0.05/lib/Net/Server/SS/PreFork.pm	2010-02-22 02:33:20.000000000 +0100
+++ p5-Net-Server-SS-PreFork-5fccc0c270e25c65ef634304630af74b48807d21/lib/Net/Server/SS/PreFork.pm	2017-06-08 19:26:51.000000000 +0200
@@ -5,6 +5,7 @@ use warnings;
 
 use Net::Server::PreFork;
 use Net::Server::Proto::TCP;
+use Net::Server::Proto::UNIX;
 use Server::Starter qw(server_ports);
 
 use base qw(Net::Server::PreFork);
@@ -17,15 +18,22 @@ sub pre_bind {
     
     my %ports = %{server_ports()};
     for my $port (sort keys %ports) {
-        my $sock = Net::Server::Proto::TCP->new();
-        if ($port =~ /^(.*):(.*?)$/) {
-            $sock->NS_host($1);
-            $sock->NS_port($2);
+        my $sock;
+        if ($port =~ /^(.*):(.*?)$/ || $port =~ /^[0-9]+$/s) {
+            $sock = Net::Server::Proto::TCP->new();
+            $sock->NS_proto('TCP');
+            if ($port =~ /^(.*):(.*?)$/) {
+              $sock->NS_host($1);
+              $sock->NS_port($2);
+            } else {
+              $sock->NS_host('*');
+              $sock->NS_port($port);
+            }
         } else {
-            $sock->NS_host('*');
+            $sock = Net::Server::Proto::UNIX->new();
+            $sock->NS_proto('UNIX');
             $sock->NS_port($port);
         }
-        $sock->NS_proto('TCP');
         $sock->fdopen($ports{$port}, 'r')
             or $self->fatal("failed to bind listening socket:$ports{$port}:$!");
         push @{$prop->{sock}}, $sock;
diff -pru --new-file Net-Server-SS-PreFork-0.05/Makefile.PL p5-Net-Server-SS-PreFork-5fccc0c270e25c65ef634304630af74b48807d21/Makefile.PL
--- Net-Server-SS-PreFork-0.05/Makefile.PL	2010-02-16 04:56:12.000000000 +0100
+++ p5-Net-Server-SS-PreFork-5fccc0c270e25c65ef634304630af74b48807d21/Makefile.PL	2017-06-08 19:26:51.000000000 +0200
@@ -10,6 +10,7 @@ requires 'Net::Server';
 requires 'Server::Starter' => 0.02;
 test_requires 'LWP::Simple';
 test_requires 'Test::TCP' => 0.06;
+test_requires 'Test::UNIXSock';
 test_requires 'HTTP::Server::Simple::CGI';
 
 auto_include;
diff -pru --new-file Net-Server-SS-PreFork-0.05/MANIFEST p5-Net-Server-SS-PreFork-5fccc0c270e25c65ef634304630af74b48807d21/MANIFEST
--- Net-Server-SS-PreFork-0.05/MANIFEST	2010-02-22 02:34:21.000000000 +0100
+++ p5-Net-Server-SS-PreFork-5fccc0c270e25c65ef634304630af74b48807d21/MANIFEST	1970-01-01 01:00:00.000000000 +0100
@@ -1,24 +0,0 @@
-Changes
-inc/HTTP/Server/Simple/CGI.pm
-inc/LWP/Simple.pm
-inc/Module/AutoInstall.pm
-inc/Module/Install.pm
-inc/Module/Install/AutoInstall.pm
-inc/Module/Install/Base.pm
-inc/Module/Install/Can.pm
-inc/Module/Install/Fetch.pm
-inc/Module/Install/Include.pm
-inc/Module/Install/Makefile.pm
-inc/Module/Install/Metadata.pm
-inc/Module/Install/Win32.pm
-inc/Module/Install/WriteAll.pm
-inc/Test/TCP.pm
-lib/Net/Server/SS/PreFork.pm
-Makefile.PL
-MANIFEST			This list of files
-META.yml
-README
-t/00-base.t
-t/01-httpd.pl
-t/01-httpd.t
-t/02-multiport.t
diff -pru --new-file Net-Server-SS-PreFork-0.05/MANIFEST.SKIP p5-Net-Server-SS-PreFork-5fccc0c270e25c65ef634304630af74b48807d21/MANIFEST.SKIP
--- Net-Server-SS-PreFork-0.05/MANIFEST.SKIP	1970-01-01 01:00:00.000000000 +0100
+++ p5-Net-Server-SS-PreFork-5fccc0c270e25c65ef634304630af74b48807d21/MANIFEST.SKIP	2017-06-08 19:26:51.000000000 +0200
@@ -0,0 +1,21 @@
+\bRCS\b
+\bCVS\b
+^MANIFEST\.
+^Makefile$
+~$
+^#
+\.old$
+^blib/
+^pm_to_blib
+^MakeMaker-\d
+\.gz$
+\.cvsignore
+^t/9\d_.*\.t
+^t/perlcritic
+^tools/
+\.svn/
+^[^/]+\.yaml$
+^[^/]+\.pl$
+^\.shipit$
+\.git
+nytprof/
diff -pru --new-file Net-Server-SS-PreFork-0.05/META.yml p5-Net-Server-SS-PreFork-5fccc0c270e25c65ef634304630af74b48807d21/META.yml
--- Net-Server-SS-PreFork-0.05/META.yml	2010-02-22 02:34:06.000000000 +0100
+++ p5-Net-Server-SS-PreFork-5fccc0c270e25c65ef634304630af74b48807d21/META.yml	1970-01-01 01:00:00.000000000 +0100
@@ -1,28 +0,0 @@
----
-abstract: 'a hot-deployable variant of Net::Server::PreFork'
-author:
-  - 'Kazuho Oku'
-build_requires:
-  ExtUtils::MakeMaker: 6.42
-  HTTP::Server::Simple::CGI: 0
-  LWP::Simple: 0
-  Test::TCP: 0.06
-configure_requires:
-  ExtUtils::MakeMaker: 6.42
-distribution_type: module
-generated_by: 'Module::Install version 0.93'
-license: perl
-meta-spec:
-  url: http://module-build.sourceforge.net/META-spec-v1.4.html
-  version: 1.4
-name: Net-Server-SS-PreFork
-no_index:
-  directory:
-    - inc
-    - t
-requires:
-  Net::Server: 0
-  Server::Starter: 0.02
-resources:
-  license: http://dev.perl.org/licenses/
-version: 0.05
diff -pru --new-file Net-Server-SS-PreFork-0.05/t/03-unix.pl p5-Net-Server-SS-PreFork-5fccc0c270e25c65ef634304630af74b48807d21/t/03-unix.pl
--- Net-Server-SS-PreFork-0.05/t/03-unix.pl	1970-01-01 01:00:00.000000000 +0100
+++ p5-Net-Server-SS-PreFork-5fccc0c270e25c65ef634304630af74b48807d21/t/03-unix.pl	2017-06-08 19:26:51.000000000 +0200
@@ -0,0 +1,28 @@
+#! /usr/bin/perl
+
+use strict;
+use warnings;
+
+use lib qw(blib/lib lib);
+
+my $server = MyServer->new()->run();
+
+package MyServer;
+
+use base qw( Net::Server::SS::PreFork );
+use Server::Starter qw(server_ports);
+
+sub new {
+  my ($class) = @_;
+
+  return $class->SUPER::new({
+    proto => 'unix',
+    port  => (values %{Server::Starter::server_ports()})[0],
+  });
+}
+
+sub process_request {
+  print getppid, "\n";
+}
+
+1;
diff -pru --new-file Net-Server-SS-PreFork-0.05/t/03-unix.t p5-Net-Server-SS-PreFork-5fccc0c270e25c65ef634304630af74b48807d21/t/03-unix.t
--- Net-Server-SS-PreFork-0.05/t/03-unix.t	1970-01-01 01:00:00.000000000 +0100
+++ p5-Net-Server-SS-PreFork-5fccc0c270e25c65ef634304630af74b48807d21/t/03-unix.t	2017-06-08 19:26:51.000000000 +0200
@@ -0,0 +1,38 @@
+use strict;
+use warnings;
+
+use LWP::Simple;
+use Test::UNIXSock;
+use Test::More tests => 3;
+use IO::Socket::UNIX;
+
+use Server::Starter qw(start_server);
+
+test_unix_sock(
+    server => sub {
+        my $path = shift;
+        start_server(
+            path => $path,
+            exec => [ $^X, qw(t/03-unix.pl) ],
+        );
+    },
+    client => sub {
+        my ($path, $server_pid) = @_;
+        sleep 1;
+        my $socket = IO::Socket::UNIX->new(
+          Peer => $path,
+        ) or die "failed to connect to unix socket:$!";
+        chomp(my $worker_pid = <$socket>);
+        like($worker_pid, qr/^\d+$/, 'send request and get pid');
+        $socket->close;
+        kill 'HUP', $server_pid;
+        sleep 5;
+        $socket = IO::Socket::UNIX->new(
+          Peer => $path,
+        ) or die "failed to connect to unix socket:$!";
+        chomp(my $new_worker_pid = <$socket>);
+        like($new_worker_pid, qr/^\d+$/, 'send request and get pid');
+        isnt($worker_pid, $new_worker_pid, 'worker pid changed');
+        $socket->close;
+    },
+);

```
