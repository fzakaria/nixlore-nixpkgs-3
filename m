From: "brokenpip3" <brokenpip3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuir: fix metadata check failure due to different package name in fork
Date: Sat, 02 Jan 2027 17:15:31 +0000
Message-ID: <610685.patch.9783d1340203@nixpkgs.nixlore.dev>
In-Reply-To: <610685@nixpkgs.nixlore.dev>
References: <610685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610685/commits/9783d1340203d2bb37cbdb888d8fcaee776625f5
X-GitHub-Login: brokenpip3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuir/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tu/tuir/package.nix b/pkgs/by-name/tu/tuir/package.nix
index 28dfff6a2b4e..08a35491e694 100644
--- a/pkgs/by-name/tu/tuir/package.nix
+++ b/pkgs/by-name/tu/tuir/package.nix
@@ -49,6 +49,11 @@ buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "tuir" ];
 
+  # the original tuir package is not maintained anymore
+  # but the fork that we use have a different python package name
+  # "tuir-continued" instead of "tuir": https://pypi.python.org/pypi/tuir-continued/
+  dontCheckPythonMetadata = true;
+
   meta = {
     description = "Browse Reddit from your Terminal (fork of rtv)";
     mainProgram = "tuir";
