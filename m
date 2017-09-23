From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qxt: fixing build with gcc6
Date: Sat, 23 Sep 2017 00:47:39 +0000
Message-ID: <29686.patch.26d6e8fcad11@nixpkgs.nixlore.dev>
In-Reply-To: <29686@nixpkgs.nixlore.dev>
References: <29686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29686/commits/26d6e8fcad116773672a43d44578354d27b0ed9a
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qxt/default.nix |  6 +++++-
 pkgs/development/libraries/qxt/gcc6.patch  | 13 +++++++++++++
 2 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/qxt/gcc6.patch

diff --git a/pkgs/development/libraries/qxt/default.nix b/pkgs/development/libraries/qxt/default.nix
index 78dbe1366729..7d4cacc4516b 100644
--- a/pkgs/development/libraries/qxt/default.nix
+++ b/pkgs/development/libraries/qxt/default.nix
@@ -11,7 +11,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ qt4 which ];
 
-  patchPhase = ''
+  patches = [
+    ./gcc6.patch
+  ];
+
+  preConfigure = ''
     patchShebangs configure
     substituteInPlace configure --replace "/bin/pwd" "${coreutils}/bin/pwd"
   '';
diff --git a/pkgs/development/libraries/qxt/gcc6.patch b/pkgs/development/libraries/qxt/gcc6.patch
new file mode 100644
index 000000000000..5fc78d164fe4
--- /dev/null
+++ b/pkgs/development/libraries/qxt/gcc6.patch
@@ -0,0 +1,13 @@
+diff --git i/src/core/qxtslotjob.cpp w/src/core/qxtslotjob.cpp
+index eee4597..9387f19 100644
+--- i/src/core/qxtslotjob.cpp
++++ w/src/core/qxtslotjob.cpp
+@@ -174,7 +174,7 @@ This uses QxtSignalWaiter so it will _not_ block your current thread.
+ 
+ QVariant QxtFuture::delayedResult(int msec)
+ {
+-    if (!waiter->wait(msec, false))
++    if (!waiter->wait(msec, NULL))
+         return QVariant();
+     return job->result();
+ }
