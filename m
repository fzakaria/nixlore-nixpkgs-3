From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] grip: Add patch to render the 'front matter' like github does
Date: Sun, 25 Feb 2018 19:52:23 +0000
Message-ID: <35579.patch.630574ebb184@nixpkgs.nixlore.dev>
In-Reply-To: <35579@nixpkgs.nixlore.dev>
References: <35579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35579/commits/630574ebb1849bf09b641f8cc23f999eb23cb55e
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4a86bc82133..5b4c9c6f1bac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4904,9 +4904,18 @@ in {
       rev = "v${version}";
       sha256 = "1768n3w40qg1njkzqjyl5gkva0h31k8h250821v69imj1zimymag";
     };
+
+    patches = [
+      # Render "front matter", used in our RFC template and elsewhere
+      (pkgs.fetchpatch {
+        url = https://github.com/joeyespo/grip/pull/249.patch;
+        sha256 = "07za5iymfv647dfrvi6hhj54a96hgjyarys51zbi08c51shqyzpg";
+      })
+    ];
+
     buildInputs = with self; [ pytest responses ];
 
-    propagatedBuildInputs = with self; [ docopt flask markdown path-and-address pygments requests ];
+    propagatedBuildInputs = with self; [ docopt flask markdown path-and-address pygments requests tabulate ];
 
     checkPhase = ''
       export PATH="$PATH:$out/bin"
