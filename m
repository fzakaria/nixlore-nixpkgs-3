From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] make-wrapper.sh: add an --unset argument
Date: Sun, 28 Feb 2016 13:37:37 +0000
Message-ID: <13542.patch.57fb1a979b86@nixpkgs.nixlore.dev>
In-Reply-To: <13542@nixpkgs.nixlore.dev>
References: <13542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13542/commits/57fb1a979b860c4ea5450f680360931463bd32e3
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--set FOO ""` is not strictly equivalent to `--unset FOO`. In the former case
the environment variable still exists with an empty string as a value.
---
 pkgs/build-support/setup-hooks/make-wrapper.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index c58a71ae330f..cdc947ea814b 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -21,6 +21,12 @@ makeWrapper() {
             echo "export $varName=$value" >> "$wrapper"
             ;;
 
+          --unset)
+            varName=${params[$((n + 1))]}
+            n=$((n + 1))
+            echo "unset $varName" >> "$wrapper"
+            ;;
+
           --run)
             command=${params[$((n + 1))]}
             n=$((n + 1))
