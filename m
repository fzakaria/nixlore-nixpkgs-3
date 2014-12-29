From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] Using the OpenJDK currency date patch for icedtea
Date: Mon, 29 Dec 2014 00:26:49 +0000
Message-ID: <5496.patch.3ee63790df7f@nixpkgs.nixlore.dev>
In-Reply-To: <5496@nixpkgs.nixlore.dev>
References: <5496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5496/commits/3ee63790df7f98b0cd6ccc9cc635aa6a92203167
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/icedtea/currency-date-range.patch    | 14 ++++++++++++++
 pkgs/development/compilers/icedtea/default.nix     |  1 +
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/compilers/icedtea/currency-date-range.patch

diff --git a/pkgs/development/compilers/icedtea/currency-date-range.patch b/pkgs/development/compilers/icedtea/currency-date-range.patch
new file mode 100644
index 000000000000..b7a2486b12c4
--- /dev/null
+++ b/pkgs/development/compilers/icedtea/currency-date-range.patch
@@ -0,0 +1,14 @@
+diff -Naur openjdk/jdk/make/tools/src/build/tools/generatecurrencydata/GenerateCurrencyData.java openjdk/jdk/make/tools/src/build/tools/generatecurrencydata/GenerateCurrencyData.java
+--- openjdk/jdk/make/tools/src/build/tools/generatecurrencydata/GenerateCurrencyData.java
++++ openjdk/jdk/make/tools/src/build/tools/generatecurrencydata/GenerateCurrencyData.java	2014-12-30 10:15:50.327905933 -0430
+@@ -281,8 +281,8 @@
+             checkCurrencyCode(newCurrency);
+             String timeString = currencyInfo.substring(4, length - 4);
+             long time = format.parse(timeString).getTime();
+-            if (Math.abs(time - System.currentTimeMillis()) > ((long) 10) * 365 * 24 * 60 * 60 * 1000) {
+-                throw new RuntimeException("time is more than 10 years from present: " + time);
++            if (Math.abs(time - System.currentTimeMillis()) > ((long) 20) * 365 * 24 * 60 * 60 * 1000) {
++                throw new RuntimeException("time is more than 20 years from present: " + time);
+             }
+             specialCaseCutOverTimes[specialCaseCount] = time;
+             specialCaseOldCurrencies[specialCaseCount] = oldCurrency;
diff --git a/pkgs/development/compilers/icedtea/default.nix b/pkgs/development/compilers/icedtea/default.nix
index 81d30d503900..8f556c89fb46 100644
--- a/pkgs/development/compilers/icedtea/default.nix
+++ b/pkgs/development/compilers/icedtea/default.nix
@@ -80,6 +80,7 @@ with srcInfo; stdenv.mkDerivation {
 
     patch -p0 < ${./cppflags-include-fix.patch}
     patch -p0 < ${./fix-java-home.patch}
+    patch -p0 < ${./currency-date-range.patch}
   '';
 
   NIX_NO_SELF_RPATH = true;
