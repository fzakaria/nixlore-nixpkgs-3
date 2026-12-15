From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jfmt-java: limit platforms to graalvm-ce-musl's platforms
Date: Tue, 15 Dec 2026 10:31:27 +0000
Message-ID: <602719.patch.5bbb06929fc5@nixpkgs.nixlore.dev>
In-Reply-To: <602719@nixpkgs.nixlore.dev>
References: <602719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602719/commits/5bbb06929fc5ad8ad159414ccfb5e16c5a948a86
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bc9d3facefe5694f2b5946ac38d653f4daae4f93)
---
 pkgs/by-name/jf/jfmt-java/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jf/jfmt-java/package.nix b/pkgs/by-name/jf/jfmt-java/package.nix
index b53bbcbd75ac..754985703673 100644
--- a/pkgs/by-name/jf/jfmt-java/package.nix
+++ b/pkgs/by-name/jf/jfmt-java/package.nix
@@ -75,6 +75,7 @@ maven_4.buildMavenPackage (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ britter ];
     mainProgram = "jfmt";
-    platforms = lib.platforms.linux;
+    # musl libc used by graalvm-ce-musl is only supported for target architecture 'x86_64-linux'.
+    platforms = graalvmPackages.graalvm-ce-musl.meta.platforms;
   };
 })
