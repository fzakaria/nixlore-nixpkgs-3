From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fetchfossil: Cleanup some copy-and-paste.
Date: Fri, 19 Aug 2016 06:12:37 +0000
Message-ID: <17837.patch.7880bc0c2149@nixpkgs.nixlore.dev>
In-Reply-To: <17837@nixpkgs.nixlore.dev>
References: <17837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17837/commits/7880bc0c21498e27523e42f8d3361492dd4fe165
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchfossil/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchfossil/default.nix b/pkgs/build-support/fetchfossil/default.nix
index 8918c1991b16..54b9e78c5d64 100644
--- a/pkgs/build-support/fetchfossil/default.nix
+++ b/pkgs/build-support/fetchfossil/default.nix
@@ -2,15 +2,14 @@
 
 {name ? null, url, rev ? null, md5 ? null, sha256 ? null}:
 
-# TODO: statically check if mercurial as the https support if the url starts woth https.
 stdenv.mkDerivation {
   name = "fossil-archive" + (if name != null then "-${name}" else "");
   builder = ./builder.sh;
   buildInputs = [fossil];
 
-  impureEnvVars = [
-    "http_proxy" "https_proxy" "ftp_proxy" "all_proxy" "no_proxy"
-  ];
+  # Envvar docs are hard to find. A link for the future:
+  # https://www.fossil-scm.org/index.html/doc/trunk/www/env-opts.md
+  impureEnvVars = [ "http_proxy" ];
 
   outputHashAlgo = if md5 != null then "md5" else "sha256";
   outputHashMode = "recursive";
