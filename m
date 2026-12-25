From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jetbrains.jdk: don't override vendor name
Date: Fri, 25 Dec 2026 22:11:47 +0000
Message-ID: <607415.patch.1a05257a68cd@nixpkgs.nixlore.dev>
In-Reply-To: <607415@nixpkgs.nixlore.dev>
References: <607415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607415/commits/1a05257a68cda9e294020c9fbac0a05e39545b75
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jetbrains-jdk/common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/jetbrains-jdk/common.nix b/pkgs/development/compilers/jetbrains-jdk/common.nix
index ce064a15ac42..6c7e0c26c1c2 100644
--- a/pkgs/development/compilers/jetbrains-jdk/common.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/common.nix
@@ -106,6 +106,9 @@ jdk.overrideAttrs (oldAttrs: {
         --with-version-string=*)
           # Omit so the version comes from the JBR source
           ;;
+        --with-vendor-name=*)
+          # Omit so the vendor stays JetBrains, which Gradle toolchains look for
+          ;;
         --with-vendor-version-string=*)
           # Replace the flag from the JDK to include that it is JBR and the package version, so it passes the installation tests
           realConfigureFlags+=('--with-vendor-version-string="${vendorVersionString}"')
