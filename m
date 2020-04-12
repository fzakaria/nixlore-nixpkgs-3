From: "Greg Price" <gnprice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] stdenv: add __structuredAttrs shell variable
Date: Sun, 12 Apr 2020 00:44:16 +0000
Message-ID: <85042.patch.26b5ce1ae2a5@nixpkgs.nixlore.dev>
In-Reply-To: <85042@nixpkgs.nixlore.dev>
References: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042/commits/26b5ce1ae2a57db1b64bbdee387a1048bcc6f04b
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In some places it's necessary to condition on structured attrs
in order to handle both cases correctly.  We'll use this variable
as a nice explicit way to spell that.
---
 pkgs/stdenv/generic/setup.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 5b8fdde57961..219fa4af7c84 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -5,6 +5,12 @@ if (( "${NIX_DEBUG:-0}" >= 6 )); then
     set -x
 fi
 
+if [ -f .attrs.sh ]; then
+    __structuredAttrs=1
+else
+    __structuredAttrs=
+fi
+
 : ${outputs:=out}
 
 
