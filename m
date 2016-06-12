From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] wxWidgets: add patch for os x 10.10
Date: Sun, 12 Jun 2016 19:59:12 +0000
Message-ID: <16192.patch.8b290428369f@nixpkgs.nixlore.dev>
In-Reply-To: <16192@nixpkgs.nixlore.dev>
References: <16192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16192/commits/8b290428369fac8365e34d64a07b9ff96387d85c
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new CF framework breaks the only available version of
wxWidgets. This should remove the breaking stuff.
---
 .../libraries/wxWidgets/darwin.patch          | 56 +++++++++++++++++++
 .../libraries/wxWidgets/default.nix           |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/libraries/wxWidgets/darwin.patch

diff --git a/pkgs/development/libraries/wxWidgets/darwin.patch b/pkgs/development/libraries/wxWidgets/darwin.patch
new file mode 100644
index 000000000000..e11c542cfee8
--- /dev/null
+++ b/pkgs/development/libraries/wxWidgets/darwin.patch
@@ -0,0 +1,56 @@
+Remove unavailable "NSOperatingSystemVersion" from wxWidgets. This should be compatible with v3.1.0.
+
+"NSOperatingSystemVersion" was apparently removed by Apple in 10.10.
+
+--- a/src/osx/cocoa/utils_base.mm
++++ b/src/osx/cocoa/utils_base.mm
+@@ -30,19 +30,6 @@
+ // our OS version is the same in non GUI and GUI cases
+ wxOperatingSystemId wxGetOsVersion(int *majorVsn, int *minorVsn)
+ {
+-#ifdef wxHAS_NSPROCESSINFO
+-    if ([NSProcessInfo instancesRespondToSelector:@selector(operatingSystemVersion)])
+-    {
+-        NSOperatingSystemVersion osVer = [NSProcessInfo processInfo].operatingSystemVersion;
+-
+-        if ( majorVsn != NULL )
+-            *majorVsn = osVer.majorVersion;
+-
+-        if ( minorVsn != NULL )
+-            *minorVsn = osVer.minorVersion;
+-    }
+-    else
+-#endif
+     {
+         // On OS X versions prior to 10.10 NSProcessInfo does not provide the OS version
+         // Deprecated Gestalt calls are required instead
+@@ -69,18 +56,6 @@ wxGCC_WARNING_RESTORE()
+ 
+ bool wxCheckOsVersion(int majorVsn, int minorVsn)
+ {
+-#ifdef wxHAS_NSPROCESSINFO
+-    if ([NSProcessInfo instancesRespondToSelector:@selector(isOperatingSystemAtLeastVersion:)])
+-    {
+-        NSOperatingSystemVersion osVer;
+-        osVer.majorVersion = majorVsn;
+-        osVer.minorVersion = minorVsn;
+-        osVer.patchVersion = 0;
+-
+-        return [[NSProcessInfo processInfo] isOperatingSystemAtLeastVersion:osVer] != NO;
+-    }
+-    else
+-#endif
+     {
+         int majorCur, minorCur;
+         wxGetOsVersion(&majorCur, &minorCur);
+@@ -133,10 +108,6 @@ wxString wxGetOsDescription()
+     if (!osName.empty())
+         osDesc += " " + osName;
+ 
+-    NSString* osVersionString = [NSProcessInfo processInfo].operatingSystemVersionString;
+-    if (osVersionString)
+-        osDesc += " " + wxCFStringRef::AsString((CFStringRef)osVersionString);
+-
+     return osDesc;
+ }
+ 
diff --git a/pkgs/development/libraries/wxWidgets/default.nix b/pkgs/development/libraries/wxWidgets/default.nix
index ef69bc1e8a69..6f363b2cb37e 100644
--- a/pkgs/development/libraries/wxWidgets/default.nix
+++ b/pkgs/development/libraries/wxWidgets/default.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation {
     (cd $out/include && ln -s wx-*/* .)
   ";
 
+  patches = [ ./darwin.patch ];
+
   passthru = {inherit gtk compat30 compat28 unicode;};
 
   checkPhase = ''
