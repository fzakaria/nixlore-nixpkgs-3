From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fetchfossil: Don't support MD5.
Date: Fri, 19 Aug 2016 06:12:39 +0000
Message-ID: <17837.patch.76b74ab2f16d@nixpkgs.nixlore.dev>
In-Reply-To: <17837@nixpkgs.nixlore.dev>
References: <17837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17837/commits/76b74ab2f16d49df3cf021ca645cb0243f3b2861
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This effectively means that SHA256 is the only way to go. I'm not really
bothered by this.
---
 pkgs/build-support/fetchfossil/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchfossil/default.nix b/pkgs/build-support/fetchfossil/default.nix
index e0bde91f1201..439c96019a41 100644
--- a/pkgs/build-support/fetchfossil/default.nix
+++ b/pkgs/build-support/fetchfossil/default.nix
@@ -1,6 +1,6 @@
 {stdenv, fossil}:
 
-{name ? null, url, rev, md5 ? null, sha256 ? null}:
+{name ? null, url, rev, sha256}:
 
 stdenv.mkDerivation {
   name = "fossil-archive" + (if name != null then "-${name}" else "");
@@ -11,9 +11,9 @@ stdenv.mkDerivation {
   # https://www.fossil-scm.org/index.html/doc/trunk/www/env-opts.md
   impureEnvVars = [ "http_proxy" ];
 
-  outputHashAlgo = if md5 != null then "md5" else "sha256";
+  outputHashAlgo = "sha256";
   outputHashMode = "recursive";
-  outputHash = if md5 != null then md5 else sha256;
+  outputHash = sha256;
 
   inherit url rev;
   preferLocalBuild = true;
