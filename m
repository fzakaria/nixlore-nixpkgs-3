From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] cyrus_sasl: pin to OpenSSL 1.0.x
Date: Mon, 22 Jan 2018 08:25:02 +0000
Message-ID: <34134.patch.bc59355ec423@nixpkgs.nixlore.dev>
In-Reply-To: <34134@nixpkgs.nixlore.dev>
References: <34134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34134/commits/bc59355ec423a301cdc0e15aa9fcead2d439e665
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5a5b88eb03a..97e309e11bf8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8314,6 +8314,7 @@ with pkgs;
   cxxtest = callPackage ../development/libraries/cxxtest { };
 
   cyrus_sasl = callPackage ../development/libraries/cyrus-sasl {
+    openssl = openssl_1_0_2;
     kerberos = if stdenv.isFreeBSD then libheimdal else kerberos;
   };
 
