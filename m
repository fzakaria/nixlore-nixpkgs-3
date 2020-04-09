From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] s3cmd: 2.0.2 -> 2.1.0
Date: Thu, 09 Apr 2020 08:03:33 +0000
Message-ID: <84784.patch.9d9ea65c5dc8@nixpkgs.nixlore.dev>
In-Reply-To: <84784@nixpkgs.nixlore.dev>
References: <84784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84784/commits/9d9ea65c5dc86be093eb0ad0fbbc900ef4bd8c5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/s3cmd/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/s3cmd/default.nix b/pkgs/tools/networking/s3cmd/default.nix
index 31b111f2b83d..873e36e28b47 100644
--- a/pkgs/tools/networking/s3cmd/default.nix
+++ b/pkgs/tools/networking/s3cmd/default.nix
@@ -2,19 +2,19 @@
 
 python2Packages.buildPythonApplication rec {
   pname = "s3cmd";
-  version = "2.0.2";
+  version = "2.1.0";
   
   src = fetchFromGitHub {
     owner  = "s3tools";
     repo   = "s3cmd";
     rev    = "v${version}";
-    sha256 = "0ninw830309cxga99gjnfghpkywf9kd6yz4wqsq85zni1dv39cdk";
+    sha256 = "0p6mbgai7f0c12pkw4s7d649gj1f8hywj60pscxvj9jsna3iifhs";
   };
 
   propagatedBuildInputs = with python2Packages; [ python_magic dateutil ];
 
   meta = with stdenv.lib; {
-    homepage = http://s3tools.org/;
+    homepage = "http://s3tools.org/";
     description = "A command-line tool to manipulate Amazon S3 buckets";
     license = licenses.gpl2;
     maintainers = [ maintainers.spwhitt ];
