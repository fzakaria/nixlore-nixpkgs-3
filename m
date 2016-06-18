From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] setup.sh: tell shellcheck to use the bash syntax
Date: Sat, 18 Jun 2016 19:30:54 +0000
Message-ID: <16315.patch.a743a6ada3b2@nixpkgs.nixlore.dev>
In-Reply-To: <16315@nixpkgs.nixlore.dev>
References: <16315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16315/commits/a743a6ada3b2909a04aba35861af88d54f45d5a0
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shellcheck is a linting tool that helps catch common errors like
unescaped strings and unused variables
---
 pkgs/stdenv/generic/setup.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 85e74461d2a4..07e9983f4f62 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+# vim: sw=4 et
 set -e
 set -o pipefail
 
