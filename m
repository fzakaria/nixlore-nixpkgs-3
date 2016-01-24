From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix set-source-date-epoch-to-latest
Date: Sun, 24 Jan 2016 22:55:05 +0000
Message-ID: <12602.patch.b0bc0e5f16ad@nixpkgs.nixlore.dev>
In-Reply-To: <12602@nixpkgs.nixlore.dev>
References: <12602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12602/commits/b0bc0e5f16adb6837a0a93aea8e95189cb3b7e71
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In some cases the $sourceRoot is missing. Explain the error explicitly instead
of showing the following cryptic error:

    find: cannot search `': No such file or directory
    /nix/store/0p1afvl8jcpi6dvsq2n58i90w9c59vz1-set-source-date-epoch-to-latest.sh: line 12: [: : integer expression expected
---
 .../setup-hooks/set-source-date-epoch-to-latest.sh          | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh b/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
index 9e325106f821..d9e7de7ece85 100644
--- a/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
+++ b/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
@@ -27,5 +27,9 @@ updateSourceDateEpoch() {
 postUnpackHooks+=(_updateSourceDateEpochFromSourceRoot)
 
 _updateSourceDateEpochFromSourceRoot() {
-    updateSourceDateEpoch "$sourceRoot"
+    if [ -z "$sourceRoot" ]; then
+      echo "warning: \$sourceRoot missing in the derivation"
+    else
+      updateSourceDateEpoch "$sourceRoot"
+    fi
 }
