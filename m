From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] spark: mark versions <= 2.2.0 && <= 2.1.2 as insecure due to CVE-2017-12612
Date: Thu, 11 Jan 2018 12:23:20 +0000
Message-ID: <33740.patch.1b763828fc2f@nixpkgs.nixlore.dev>
In-Reply-To: <33740@nixpkgs.nixlore.dev>
References: <33740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33740/commits/1b763828fc2f0d18827488852e1c60a81166fc6d
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Details can be retrieve at [1].

[1] https://spark.apache.org/security.html

(cherry picked from commit 9213d0cfa54883311462b82938bf05fad0ff2465)
---
 pkgs/applications/networking/cluster/spark/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/spark/default.nix b/pkgs/applications/networking/cluster/spark/default.nix
index 837447fe60fb..b2b207a8f364 100644
--- a/pkgs/applications/networking/cluster/spark/default.nix
+++ b/pkgs/applications/networking/cluster/spark/default.nix
@@ -67,6 +67,7 @@ stdenv.mkDerivation rec {
     license          = stdenv.lib.licenses.asl20;
     platforms        = stdenv.lib.platforms.all;
     maintainers      = with maintainers; [ thoughtpolice offline ];
+    knownVulnerabilities = optional (!((versionAtLeast version "2.2.0") || (versionOlder version "2.2.0" && versionAtLeast version "2.1.2"))) "CVE-2017-12612";
     repositories.git = git://git.apache.org/spark.git;
   };
 }
