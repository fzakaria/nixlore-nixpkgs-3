From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: Provide GIT_SSL_CAINFO if missing
Date: Thu, 09 Oct 2014 15:11:22 +0000
Message-ID: <4440.patch.88a6cde0d5c6@nixpkgs.nixlore.dev>
In-Reply-To: <4440@nixpkgs.nixlore.dev>
References: <4440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4440/commits/88a6cde0d5c6ac87600c7e93d57b6bd06f7ca885
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git/default.nix       | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index b21cd35b7016..c0cde47bf588 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -83,6 +83,13 @@ stdenv.mkDerivation {
       # gitweb.cgi, need to patch so that it's found
       sed -i -e "s|'compressor' => \['gzip'|'compressor' => ['${gzip}/bin/gzip'|" \
           $out/share/gitweb/gitweb.cgi
+
+      # make sure it finds the CA certificates
+      # SSL_CERT_FILE is set by etc/profile.d/nix.sh
+      for f in $(grep -rl GIT_SSL_CAINFO $out/libexec/git-core/); do
+        wrapProgram "$f" \
+            --run '[ -z "$GIT_SSL_CAINFO" -a -n "$SSL_CERT_FILE" ] && export GIT_SSL_CAINFO="$SSL_CERT_FILE"'
+      done
     ''
 
    + (if svnSupport then
