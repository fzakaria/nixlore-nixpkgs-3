From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fetchbzr: prevent log creation in HOME
Date: Fri, 15 Jun 2018 18:45:49 +0000
Message-ID: <42076.patch.3c213144e6ac@nixpkgs.nixlore.dev>
In-Reply-To: <42076@nixpkgs.nixlore.dev>
References: <42076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42076/commits/3c213144e6acd708d89159d3b9100972408d5e95
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchbzr/builder.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/fetchbzr/builder.sh b/pkgs/build-support/fetchbzr/builder.sh
index e424fd92d51e..c0cc8fb6c964 100644
--- a/pkgs/build-support/fetchbzr/builder.sh
+++ b/pkgs/build-support/fetchbzr/builder.sh
@@ -2,7 +2,12 @@ source "$stdenv/setup"
 
 header "exporting \`$url' (revision $rev) into \`$out'"
 
+# avoid creating a log file ~/.bzr.log,
+# because nixbld user have no home
+export BZR_LOG=/dev/null
+
 # Perform a lightweight checkout so that we don't end up importing
+
 # all the repository's history.
 BZR_LOG=/dev/null bzr -Ossl.cert_reqs=none export -r "$rev" --format=dir "$out" "$url"
 
