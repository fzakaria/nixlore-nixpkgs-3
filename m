From: "Marcel Schramm" <marceloschr@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add an application package for the latest version of https://github.com/Bios-Marcel/cordless.
Date: Wed, 10 Jul 2019 23:13:29 +0000
Message-ID: <64608.patch.e6fa770ab189@nixpkgs.nixlore.dev>
In-Reply-To: <64608@nixpkgs.nixlore.dev>
References: <64608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64608/commits/e6fa770ab1892d420de5bac5ca703048262a9ce8
X-GitHub-Login: Bios-Marcel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/cordless/default.nix   | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/cordless/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/cordless/default.nix b/pkgs/applications/networking/instant-messengers/cordless/default.nix
new file mode 100644
index 000000000000..dfccb7bff77e
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/cordless/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, buildGoModule, fetchurl }:
+
+buildGoModule rec {
+  name = "cordless-${version}";
+  version = "2019-06-13";
+
+  src = fetchurl {
+    url = "https://github.com/Bios-Marcel/cordless/archive/${version}.tar.gz";
+    sha256 = "ef9c4db21b7c75a5263281ed783c905b47e752f8b596575e0a41cd6e7d450566";
+  };
+
+  doCheck = true;
+
+  modSha256 = "08a1dg4d7fjdy8w3sbri3ik8k7c1snpa0rzwinal6inzmdyancys";
+
+  subPackages = [ "." ];
+
+  meta = with stdenv.lib; {
+    description = "A third party Discord client.";
+    longDescription = ''
+      Cordless is a third party Discord client that runs on the
+      commandline and aims to have a low memory footprint and
+      bandwidth consumption.
+    '';
+    homepage = https://www.github.com/Bios-Marcel/cordless;
+    license = licenses.bsd3;
+    maintainers = [ "Marcel Schramm <marceloschr@googlemail.com>" ];
+    platforms = platforms.linux;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45b72d011d20..e3d97254a979 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -740,6 +740,8 @@ in
 
   cozy = callPackage ../applications/audio/cozy-audiobooks { };
 
+  cordless = callPackage ../applications/networking/instant-messengers/cordless { };
+
   ctrtool = callPackage ../tools/archivers/ctrtool { };
 
   crumbs = callPackage ../applications/misc/crumbs { };
