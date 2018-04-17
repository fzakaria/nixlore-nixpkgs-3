From: "Jean-Baptiste Giraudeau" <jb.giraudeau@lombardodier.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] blobfuse: add jbgi (my-self) as maintainer.
Date: Tue, 17 Apr 2018 14:39:07 +0000
Message-ID: <39073.patch.1e668936493b@nixpkgs.nixlore.dev>
In-Reply-To: <39073@nixpkgs.nixlore.dev>
References: <39073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39073/commits/1e668936493b58b749cc5407bbbb6347bda02437
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             | 5 +++++
 pkgs/tools/filesystems/blobfuse/default.nix | 1 +
 2 files changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 839458dbfc9a..785bd5aa704e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1706,6 +1706,11 @@
     github = "jbedo";
     name = "Justin Bedő";
   };
+  jbgi = {
+    email = "jb@giraudeau.info";
+    github = "jbgi";
+    name = "Jean-Baptiste Giraudeau";
+  };
   jcumming = {
     email = "jack@mudshark.org";
     name = "Jack Cummings";
diff --git a/pkgs/tools/filesystems/blobfuse/default.nix b/pkgs/tools/filesystems/blobfuse/default.nix
index 40652eac985d..c01f8c17a8c4 100644
--- a/pkgs/tools/filesystems/blobfuse/default.nix
+++ b/pkgs/tools/filesystems/blobfuse/default.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "Mount an Azure Blob storage as filesystem through FUSE";
     license = licenses.mit;
+    maintainers = with maintainers; [ jbgi ];
     platforms = platforms.linux;
   };
 }
