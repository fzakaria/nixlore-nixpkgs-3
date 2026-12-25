From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jetbrains.jdk: fix specifying version string
Date: Fri, 25 Dec 2026 22:11:46 +0000
Message-ID: <607415.patch.6909280c9531@nixpkgs.nixlore.dev>
In-Reply-To: <607415@nixpkgs.nixlore.dev>
References: <607415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607415/commits/6909280c95315f08e29f275978743da007400765
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jetbrains-jdk/common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/jetbrains-jdk/common.nix b/pkgs/development/compilers/jetbrains-jdk/common.nix
index f2f8f2d56344..ce064a15ac42 100644
--- a/pkgs/development/compilers/jetbrains-jdk/common.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/common.nix
@@ -103,6 +103,9 @@ jdk.overrideAttrs (oldAttrs: {
         --host=*)
           # intentionally omit flag
           ;;
+        --with-version-string=*)
+          # Omit so the version comes from the JBR source
+          ;;
         --with-vendor-version-string=*)
           # Replace the flag from the JDK to include that it is JBR and the package version, so it passes the installation tests
           realConfigureFlags+=('--with-vendor-version-string="${vendorVersionString}"')
