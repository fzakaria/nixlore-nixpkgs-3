From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] SystemdJournal2Gelf: init at 2016-04-16
Date: Wed, 20 Jul 2016 18:53:32 +0000
Message-ID: <17128.patch.81c6a4943662@nixpkgs.nixlore.dev>
In-Reply-To: <17128@nixpkgs.nixlore.dev>
References: <17128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17128/commits/81c6a4943662128c512eb5810b8fb10f7a5655ed
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 283941b702fe..16824e0bcb02 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -4262,5 +4262,26 @@ let
     repo = "gohai";
     sha256 = "0dvrv7skc0k8zd83gbwml8c02wjwldhxhhgzmwdfvvaqc00qz2c0";
     propagatedBuildInputs = [ seelog gopsutil ];
+
+  go-gelf = buildFromGitHub rec {
+    rev = "4bc6123df0946a1c23fd54e0c1d0ed68b44fd99f";
+    version = "2014-06-04";
+    owner = "DECK36";
+    repo = "go-gelf";
+    sha256 = "071zdwcl8ld05gv88yym1p7xq72igd6jj05n5d7v01hn6rvj48ay";
+  };
+
+  SystemdJournal2Gelf = buildFromGitHub rec {
+    rev = "aba2f24e59f190ab8830bf40f92f890e62a9ec9f";
+    version = "2016-04-16";
+    owner = "parse-nl";
+    repo = "SystemdJournal2Gelf";
+    sha256 = "012fmnb44681dgz21n1dlb6vh923bpk5lkqir1q40kfz6pacq64n";
+    propagatedBuildInputs = [ go-gelf ];
+    postBuild = "go build $src/SystemdJournal2Gelf.go";
+    postInstall = ''
+      mkdir -p $bin/bin
+      mv SystemdJournal2Gelf $bin/bin
+    '';
   };
 }; in self
