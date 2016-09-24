From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug Fix Bonanza: Triage Vulnerabilities Since 16.03 (Vulnerability Roundup 1)
Date: Sat, 24 Sep 2016 12:23:46 +0000
Message-ID: <18856.c249362160@nixpkgs.nixlore.dev>
In-Reply-To: <18856@nixpkgs.nixlore.dev>
References: <18856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18856#issuecomment-249362160
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our dhcp needs updating for  CVE-2015-8605 but I'm getting a build error:

``` diff
diff --git a/pkgs/tools/networking/dhcp/default.nix b/pkgs/tools/networking/dhcp/default.nix
index c3cdaff..208eacc 100644
--- a/pkgs/tools/networking/dhcp/default.nix
+++ b/pkgs/tools/networking/dhcp/default.nix
@@ -4,11 +4,11 @@

 stdenv.mkDerivation rec {
   name = "dhcp-${version}";
-  version = "4.3.3";
-  
+  version = "4.3.4";
+
   src = fetchurl {
     url = "http://ftp.isc.org/isc/dhcp/${version}/${name}.tar.gz";
-    sha256 = "1pjy4lylx7dww1fp2mk5ikya5vxaf97z70279j81n74vn12ljg2m";
+    sha256 = "0zk0imll6bfyp9p4ndn8h6s4ifijnw5bhixswifr5rnk7pp5l4gm";
   };
```

```
rm -f libomapi.a
/nix/store/v77miigq2dx55ga1hxfv3k7v9a873472-binutils-2.27/bin/ar cru libomapi.a protocol.o buffer.o alloc.o result.o connection.o errwarn.o listener.o dispatch.o generic.o support.o handle.o message.o convert.o hash.o auth.o inet_addr.o array.o trace.o toisc.o iscprint.o isclib.o 
/nix/store/v77miigq2dx55ga1hxfv3k7v9a873472-binutils-2.27/bin/ar: `u' modifier ignored since `D' is the default (see `U')
ranlib libomapi.a
gcc -DHAVE_CONFIG_H -I. -I../includes     -g -O2 -Wall  -I../includes -I/nix/store/afysbgj2dkdkcrmr4lwlp6i2nxs30jyg-bind-9.10.4-P2-dev/include -c -o test.o test.c
make[1]: *** No rule to make target '/nix/store/afysbgj2dkdkcrmr4lwlp6i2nxs30jyg-bind-9.10.4-P2-dev/lib/libirs.a', needed by 'svtest'.  Stop.
```
