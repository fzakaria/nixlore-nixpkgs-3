From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perlPackages.ApacheAuthCookie: disable tests on linux
Date: Sat, 04 Aug 2018 02:52:16 +0000
Message-ID: <44437.patch.9dd4540f3ce2@nixpkgs.nixlore.dev>
In-Reply-To: <44437@nixpkgs.nixlore.dev>
References: <44437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44437/commits/9dd4540f3ce2aa5bbb9b232051dd4c36d48dab96
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ca3326cfa680..004fd3a663b0 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -214,6 +214,11 @@ let self = _self // overrides; _self = with self; {
     };
     buildInputs = [ ApacheTest URI ];
     propagatedBuildInputs = [ ClassLoad HTTPBody HashMultiValue WWWFormUrlEncoded ];
+
+    # Fails because /etc/protocols is not available in sandbox and make
+    # getprotobyname('tcp') in ApacheTest fail.
+    doCheck = !stdenv.isLinux;
+
     meta = {
       homepage = http://search.cpan.org/dist/Apache-AuthCookie/;
       description = "Perl Authentication and Authorization via cookies";
