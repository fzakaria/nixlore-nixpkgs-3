From: "Aaron Bull Schaefer" <aaron@elasticdog.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible_2_3: 2.3.1.0 -> 2.3.2.0
Date: Wed, 25 Oct 2017 19:41:43 +0000
Message-ID: <30803.patch.19fda23a5088@nixpkgs.nixlore.dev>
In-Reply-To: <30803@nixpkgs.nixlore.dev>
References: <30803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30803/commits/19fda23a508882064b464ea5a0631ed2b23b2a52
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ansible/2.3.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/ansible/2.3.nix b/pkgs/tools/admin/ansible/2.3.nix
index 599ea75836c9..7330b7d0858b 100644
--- a/pkgs/tools/admin/ansible/2.3.nix
+++ b/pkgs/tools/admin/ansible/2.3.nix
@@ -6,12 +6,12 @@
 
 pythonPackages.buildPythonPackage rec {
   pname = "ansible";
-  version = "2.3.1.0";
+  version = "2.3.2.0";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "http://releases.ansible.com/ansible/${name}.tar.gz";
-    sha256 = "1xdr82fy8gahxh3586wm5k1bxksys7yl1f2n24shrk8gf99qyjyd";
+    sha256 = "1sv8666vw6fi93jlgkwd4lxkfn75yqczfvk129zlh8ll4wjv8qq5";
   };
 
   prePatch = ''
@@ -30,7 +30,7 @@ pythonPackages.buildPythonPackage rec {
   meta = with stdenv.lib; {
     homepage = http://www.ansible.com;
     description = "A simple automation tool";
-    license = with licenses; [ gpl3] ;
+    license = with licenses; [ gpl3 ] ;
     maintainers = with maintainers; [
       jgeerds
       joamaki
