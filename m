From: "DarkGuibrine" <me@darkgui.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] keyguard: raise the gradle daemon heap to 6 GiB
Date: Fri, 18 Dec 2026 01:56:22 +0000
Message-ID: <604029.patch.f5dd2ed40667@nixpkgs.nixlore.dev>
In-Reply-To: <604029@nixpkgs.nixlore.dev>
References: <604029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604029/commits/f5dd2ed40667388b3fbc7bbbda353d87bd530689
X-GitHub-Login: DarkGuibrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218015622.3QbzrUYiTtl6XCcdCPBvPaVugu8CWJTwU4bPnsZh2RY@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 pkgs/by-name/ke/keyguard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 6474d9180e72..55f424673234 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -66,9 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    # gradle wants 8 GiB
+    # 4 GiB is not enough for the Kotlin compile, 8 GiB can exhaust the machine
     substituteInPlace gradle.properties \
-      --replace-fail 'org.gradle.jvmargs=-Xmx8g' 'org.gradle.jvmargs=-Xmx4g'
+      --replace-fail 'org.gradle.jvmargs=-Xmx8g' 'org.gradle.jvmargs=-Xmx6g'
 
     # point cargo at the vendored crates
     mkdir -p .cargo util/crypto/.cargo
