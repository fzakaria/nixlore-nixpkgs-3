From: "Marius Bergmann" <marius@yeai.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.Socket6: fix sv_undef compilation error
Date: Sun, 01 Apr 2018 09:08:56 +0000
Message-ID: <38292.patch.6722684848e8@nixpkgs.nixlore.dev>
In-Reply-To: <38292@nixpkgs.nixlore.dev>
References: <38292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38292/commits/6722684848e89a4ed183b4aadaa9b5f3a45acaf8
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Socket6.xs redefines `PV_sv_undef`, which breaks compilation from
306d5cdf03ad6375861a20b8885ef38699ca3c23. I added a patch to remove this
redefinition. Compilation is now working again.
---
 .../perl-modules/Socket6-sv_undef.patch        | 18 ++++++++++++++++++
 pkgs/top-level/perl-packages.nix               |  1 +
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/perl-modules/Socket6-sv_undef.patch

diff --git a/pkgs/development/perl-modules/Socket6-sv_undef.patch b/pkgs/development/perl-modules/Socket6-sv_undef.patch
new file mode 100644
index 000000000000..3ed4b61b6d3e
--- /dev/null
+++ b/pkgs/development/perl-modules/Socket6-sv_undef.patch
@@ -0,0 +1,18 @@
+diff --git a/Socket6.xs b/Socket6.xs
+index 05c791c..058e9d9 100644
+--- a/Socket6.xs
++++ b/Socket6.xs
+@@ -105,10 +105,6 @@ const struct in6_addr in6addr_loopback = IN6ADDR_LOOPBACK_INIT;
+ #define	HAVE_INET_PTON		1
+ #endif
+ 
+-#ifndef HAVE_PL_SV_UNDEF
+-#define	PL_sv_undef		sv_undef
+-#endif
+-
+ static int
+ not_here(char *s)
+ {
+-- 
+2.16.3
+
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 155292ed71a8..6a5e31ddd81f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12464,6 +12464,7 @@ let self = _self // overrides; _self = with self; {
     };
     setOutputFlags = false;
     buildInputs = [ pkgs.which ];
+    patches = [ ../development/perl-modules/Socket6-sv_undef.patch ];
     meta = {
       description = "IPv6 related part of the C socket.h defines and structure manipulators";
       license = stdenv.lib.licenses.bsd3;
