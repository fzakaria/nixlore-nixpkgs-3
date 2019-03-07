From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow custom nssdb in Chromium
Date: Thu, 07 Mar 2019 18:30:07 +0000
Message-ID: <57035.patch.124932cdfd8f@nixpkgs.nixlore.dev>
In-Reply-To: <57035@nixpkgs.nixlore.dev>
References: <57035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57035/commits/124932cdfd8f7d4e205791e6482c5aa6c5abfced
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/common.nix   |  1 +
 .../chromium/patches/custom_nssdb.patch       | 51 +++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/chromium/patches/custom_nssdb.patch

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 5d59f7514c60..81e7776b08a6 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -132,6 +132,7 @@ let
     patches = optional enableWideVine ./patches/widevine.patch ++ [
       ./patches/nix_plugin_paths_68.patch
       ./patches/remove-webp-include-69.patch
+      ./patches/custom_nssdb.patch
 
       # Unfortunately, chromium regularly breaks on major updates and
       # then needs various patches backported in order to be compiled with GCC.
diff --git a/pkgs/applications/networking/browsers/chromium/patches/custom_nssdb.patch b/pkgs/applications/networking/browsers/chromium/patches/custom_nssdb.patch
new file mode 100644
index 000000000000..493941f08e93
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/patches/custom_nssdb.patch
@@ -0,0 +1,51 @@
+diff --git a/base/base_paths.cc b/base/base_paths.cc
+index e3f322e72a97..45f396ba7d42 100644
+--- a/base/base_paths.cc
++++ b/base/base_paths.cc
+@@ -14,6 +14,14 @@ bool PathProvider(int key, FilePath* result) {
+   // NOTE: DIR_CURRENT is a special case in PathService::Get
+ 
+   switch (key) {
++    case DIR_NSS: {
++      const char* nss_dir = getenv("CHROMIUM_NSS");
++      if (nss_dir && nss_dir[0]) {
++        *result = FilePath(nss_dir);
++        return true;
++      }
++      return false;
++    }
+     case DIR_EXE:
+       if (!PathService::Get(FILE_EXE, result))
+         return false;
+diff --git a/base/base_paths.h b/base/base_paths.h
+index 2a163f48d43e..19f2b7b9e061 100644
+--- a/base/base_paths.h
++++ b/base/base_paths.h
+@@ -47,7 +47,8 @@ enum BasePathKey {
+ 
+   DIR_TEST_DATA,  // Used only for testing.
+ 
+-  PATH_END
++  PATH_END,
++  DIR_NSS
+ };
+ 
+ }  // namespace base
+diff --git a/crypto/nss_util.cc b/crypto/nss_util.cc
+index 97d6648f3a22..d2657260f002 100644
+--- a/crypto/nss_util.cc
++++ b/crypto/nss_util.cc
+@@ -100,7 +100,12 @@ base::FilePath GetInitialConfigDirectory() {
+     database_dir.clear();
+   return database_dir;
+ #else
+-  return GetDefaultConfigDirectory();
++  base::FilePath nssDir;
++  base::PathService::Get(base::DIR_NSS, &nssDir);
++  if (!base::PathExists(nssDir))
++    return nssDir;
++  else
++    return GetDefaultConfigDirectory();
+ #endif  // defined(OS_CHROMEOS)
+ }
+ 
