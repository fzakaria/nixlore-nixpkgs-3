From: "Uri Baghin" <uri@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bintools-wrapper: add support for frameworks
Date: Wed, 13 Jun 2018 06:12:12 +0000
Message-ID: <41914.patch.740271a2ce08@nixpkgs.nixlore.dev>
In-Reply-To: <41914@nixpkgs.nixlore.dev>
References: <41914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41914/commits/740271a2ce0875c5063d7ba1bdb20c753b6a69d3
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/setup-hook.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
index 025f6aa6e7aa..e8398edcc7dc 100644
--- a/pkgs/build-support/bintools-wrapper/setup-hook.sh
+++ b/pkgs/build-support/bintools-wrapper/setup-hook.sh
@@ -22,6 +22,10 @@ bintoolsWrapper_addLDVars () {
     if [[ -d "$1/lib" ]]; then
         export NIX_${role_pre}LDFLAGS+=" -L$1/lib"
     fi
+
+    if [[ -d "$1/Library/Frameworks" ]]; then
+        export NIX_${role_pre}LDFLAGS+=" -F$1/Library/Frameworks"
+    fi
 }
 
 # See ../setup-hooks/role.bash
