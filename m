From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.filebrowser_safe: disable tests
Date: Mon, 31 Oct 2016 15:35:18 +0000
Message-ID: <20019.patch.830a9bf4fbe1@nixpkgs.nixlore.dev>
In-Reply-To: <20019@nixpkgs.nixlore.dev>
References: <20019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20019/commits/830a9bf4fbe124e60fd1c2541249d8a7411f6312
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The distribution do not seem to include tests, and fails when trying to
run them
---
 pkgs/top-level/python-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 185043b27e3c..744af1ef1370 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10706,6 +10706,9 @@ in {
 
     buildInputs = [ self.django ];
 
+    # There is no test embedded
+    doCheck = false;
+
     meta = {
       description = "A snapshot of django-filebrowser for the Mezzanine CMS";
       longDescription = ''
