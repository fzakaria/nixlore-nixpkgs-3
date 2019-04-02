From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Add pathes to link, which apparently does not help at all
Date: Tue, 02 Apr 2019 11:33:14 +0000
Message-ID: <58777.patch.64d77242a46d@nixpkgs.nixlore.dev>
In-Reply-To: <58777@nixpkgs.nixlore.dev>
References: <58777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58777/commits/64d77242a46d6abb2248ae838e877dafb34b25fc
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-debian/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/build-debian/default.nix b/pkgs/build-support/build-debian/default.nix
index aef49b8ce308..44a069b59927 100644
--- a/pkgs/build-support/build-debian/default.nix
+++ b/pkgs/build-support/build-debian/default.nix
@@ -50,6 +50,7 @@ let
   debPackageFor = pkg: name: pkgs.buildEnv {
     inherit name;
     paths = makeDeb pkg;
+    pathsToLink = [ "/bin" ];
   };
 in
 {
