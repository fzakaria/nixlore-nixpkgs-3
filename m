From: "Alex Ermolov" <aaermolov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] added alex3rd to maintainers list
Date: Wed, 05 Jun 2019 13:11:21 +0000
Message-ID: <62730.patch.8d1374bbe114@nixpkgs.nixlore.dev>
In-Reply-To: <62730@nixpkgs.nixlore.dev>
References: <62730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62730/commits/8d1374bbe11474e6d4577f4554f3548ea1afad1b
X-GitHub-Login: wiedzmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                              | 5 +++++
 .../git-and-tools/git-quick-stats/default.nix                | 1 +
 2 files changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c9dc8319301c..330d5e303f17 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -250,6 +250,11 @@
     github = "akru";
     name = "Alexander Krupenkin ";
   };
+  alex3rd = {
+    email = "aaermolov@gmail.com";
+    github = "wiedzmin";
+    name = "Alex Ermolov";
+  };
   alexchapman = {
     email = "alex@farfromthere.net";
     github = "AJChapman";
diff --git a/pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix b/pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix
index e040b34139c3..85017acbe891 100644
--- a/pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation rec {
     meta = with stdenv.lib; {
         description = "Simple and efficient tool to access various statistics in git repository";
         homepage = "https://github.com/arzzen/git-quick-stats";
+        maintainers = [ maintainers.alex3rd ];
         license = licenses.mit;
         platforms = platforms.unix;
     };
