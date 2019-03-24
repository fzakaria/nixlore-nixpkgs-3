From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] firefox: make configuration paths configurable through the environment
Date: Sun, 24 Mar 2019 08:08:17 +0000
Message-ID: <58195.patch.0e729d6bea6f@nixpkgs.nixlore.dev>
In-Reply-To: <58195@nixpkgs.nixlore.dev>
References: <58195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58195/commits/0e729d6bea6fbb5d9d2df0d0763f8d39e769b2ef
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds patches to make the paths where firefox looks for the
enterprise policies file (policies.json) and the autoconfig file
(mozilla.cfg) configurable by setting the environment variables
MOZ_POLICIES_DIR and MOZ_AUTOCONFIG_DIR respectively.
---
 .../firefox/env_var_for_autoconfig.patch      | 33 +++++++++++++++++++
 .../firefox/env_var_for_policies.patch        | 22 +++++++++++++
 .../networking/browsers/firefox/packages.nix  |  2 ++
 3 files changed, 57 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/firefox/env_var_for_autoconfig.patch
 create mode 100644 pkgs/applications/networking/browsers/firefox/env_var_for_policies.patch

diff --git a/pkgs/applications/networking/browsers/firefox/env_var_for_autoconfig.patch b/pkgs/applications/networking/browsers/firefox/env_var_for_autoconfig.patch
new file mode 100644
index 000000000000..a8f848af074e
--- /dev/null
+++ b/pkgs/applications/networking/browsers/firefox/env_var_for_autoconfig.patch
@@ -0,0 +1,33 @@
+diff --git a/extensions/pref/autoconfig/src/nsReadConfig.cpp b/extensions/pref/autoconfig/src/nsReadConfig.cpp
+--- a/extensions/pref/autoconfig/src/nsReadConfig.cpp
++++ b/extensions/pref/autoconfig/src/nsReadConfig.cpp
+@@ -23,6 +23,7 @@
+ #include "nsString.h"
+ #include "nsCRT.h"
+ #include "nspr.h"
++#include "prenv.h"
+ #include "nsXULAppAPI.h"
+ 
+ extern bool sandboxEnabled;
+@@ -237,8 +238,19 @@ nsresult nsReadConfig::openAndEvaluateJSFile(const char *aFileName,
+   nsCOMPtr<nsIInputStream> inStr;
+   if (isBinDir) {
+     nsCOMPtr<nsIFile> jsFile;
+-    rv = NS_GetSpecialDirectory(NS_GRE_DIR, getter_AddRefs(jsFile));
+-    if (NS_FAILED(rv)) return rv;
++
++    const char* pathVar = PR_GetEnv("MOZ_AUTOCONFIG_DIR");
++    if (pathVar && *pathVar) {
++      rv = NS_NewNativeLocalFile(nsDependentCString(pathVar), false, getter_AddRefs(jsFile));
++      if (NS_FAILED(rv)) {
++        rv = NS_GetSpecialDirectory(NS_GRE_DIR, getter_AddRefs(jsFile));
++        if (NS_FAILED(rv)) return rv;
++      }
++    } else {
++      rv = NS_GetSpecialDirectory(NS_GRE_DIR, getter_AddRefs(jsFile));
++      if (NS_FAILED(rv)) return rv;
++    }
++
+ 
+     rv = jsFile->AppendNative(nsDependentCString(aFileName));
+     if (NS_FAILED(rv)) return rv;
diff --git a/pkgs/applications/networking/browsers/firefox/env_var_for_policies.patch b/pkgs/applications/networking/browsers/firefox/env_var_for_policies.patch
new file mode 100644
index 000000000000..ce16059703c3
--- /dev/null
+++ b/pkgs/applications/networking/browsers/firefox/env_var_for_policies.patch
@@ -0,0 +1,22 @@
+diff --git a/browser/components/enterprisepolicies/EnterprisePolicies.js b/browser/components/enterprisepolicies/EnterprisePolicies.js
+--- a/browser/components/enterprisepolicies/EnterprisePolicies.js
++++ b/browser/components/enterprisepolicies/EnterprisePolicies.js
+@@ -5,6 +5,8 @@
+ ChromeUtils.import("resource://gre/modules/XPCOMUtils.jsm");
+ ChromeUtils.import("resource://gre/modules/Services.jsm");
+ ChromeUtils.import("resource://gre/modules/AppConstants.jsm");
++ChromeUtils.import("resource://gre/modules/FileUtils.jsm");
++ChromeUtils.import("resource://gre/modules/Subprocess.jsm");
+ 
+ XPCOMUtils.defineLazyModuleGetters(this, {
+   WindowsGPOParser: "resource:///modules/policies/WindowsGPOParser.jsm",
+@@ -341,7 +343,8 @@ class JSONPoliciesProvider {
+   _getConfigurationFile() {
+     let configFile = null;
+     try {
+-      configFile = Services.dirsvc.get("XREAppDist", Ci.nsIFile);
++      const env = Subprocess.getEnvironment();
++      configFile = env.MOZ_POLICIES_DIR ? new FileUtils.File(env.MOZ_POLICIES_DIR) : Services.dirsvc.get("XREAppDist", Ci.nsIFile);
+       configFile.append(POLICIES_FILENAME);
+     } catch (ex) {
+       // Getting the correct directory will fail in xpcshell tests. This should
diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index 537e050cf3b4..86dad192debf 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -18,6 +18,8 @@ rec {
 
     patches = [
       ./no-buildconfig-ffx65.patch
+      ./env_var_for_policies.patch
+      ./env_var_for_autoconfig.patch
     ];
 
     extraNativeBuildInputs = [ python3 ];
