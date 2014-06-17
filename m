From: "Paul Woolcock" <pwoolcoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add OPENSSL_X509_CERT_FILE to the `git` command environment
Date: Tue, 17 Jun 2014 01:56:43 +0000
Message-ID: <2989.patch.88b5578a579c@nixpkgs.nixlore.dev>
In-Reply-To: <2989@nixpkgs.nixlore.dev>
References: <2989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2989/commits/88b5578a579ca7eefc8ac5507f9a5be3cc3684ca
X-GitHub-Login: pwoolcoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git/default.nix          | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index f95b5a493a65..ce1344906208 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -82,6 +82,10 @@ stdenv.mkDerivation {
       # gitweb.cgi, need to patch so that it's found
       sed -i -e "s|'compressor' => \['gzip'|'compressor' => ['${gzip}/bin/gzip'|" \
           $out/share/gitweb/gitweb.cgi
+
+      wrapProgram $out/bin/git \
+          --set GIT_SSL_CAINFO "\$OPENSSL_X509_CERT_FILE"
+
     ''
 
    + (if svnSupport then
