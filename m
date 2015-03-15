From: "Benjamin Staffin" <ben@folsomlabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesos-dns: Update to newer commit
Date: Sun, 15 Mar 2015 21:08:18 +0000
Message-ID: <6822.patch.dec05e9b285d@nixpkgs.nixlore.dev>
In-Reply-To: <6822@nixpkgs.nixlore.dev>
References: <6822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6822/commits/dec05e9b285da308beaae85d063ba5c789b25895
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notable upstream changes:
- Support for multiple ports per task
- Records generated for mesos master nodes
- SRV records resolve to hostnames rather than IPs
- Query handling is now properly case-insensitive
- Better AAAA record handling
---
 pkgs/servers/dns/mesos-dns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/dns/mesos-dns/default.nix b/pkgs/servers/dns/mesos-dns/default.nix
index 5b7d96c14cf8..bf672aa89d84 100644
--- a/pkgs/servers/dns/mesos-dns/default.nix
+++ b/pkgs/servers/dns/mesos-dns/default.nix
@@ -11,8 +11,8 @@ buildGoPackage rec {
   src = fetchFromGitHub {
     owner = "mesosphere";
     repo = "mesos-dns";
-    rev = "29940029d4b0c17142373c3280a8b452722b665b";
-    sha256 = "1fycywhdyymibsahjqx9vnigk3pdis3hnmfbxp74pmd9xqqlyv1n";
+    rev = "f37051fc5a723eb021797e7d57d92755c011a28e";
+    sha256 = "0djzd4zdpr4dcp56rqprncan6pcff6gy4wxi9572fmni2ldj4l15";
   };
 
   # Avoid including the benchmarking test helper in the output:
