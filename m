From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] makeBinPath: guess outputs
Date: Wed, 13 Apr 2016 13:14:20 +0000
Message-ID: <14658.patch.5ef56700b9e1@nixpkgs.nixlore.dev>
In-Reply-To: <14658@nixpkgs.nixlore.dev>
References: <14658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14658/commits/5ef56700b9e142978673db5889579a0838956d49
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index f9145f34832e..6818e589bc1c 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -109,7 +109,8 @@ rec {
        makeBinPath ["/root" "/usr" "/usr/local"]
        => "/root/bin:/usr/bin:/usr/local/bin"
   */
-  makeBinPath = makeSearchPath "bin";
+  makeBinPath = pkgs: makeSearchPath "bin"
+    (map (pkg: pkg.bin or (pkg.out or pkg)) pkgs);
 
 
   /* Construct a perl search path (such as $PERL5LIB)
