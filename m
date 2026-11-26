From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] butterfly: enable strictDeps, structuredAttrs for runCommand
Date: Thu, 26 Nov 2026 14:41:28 +0000
Message-ID: <593662.patch.7340c275313b@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/7340c275313b5e09e6842d6a74c67f2b7afadd80
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144128.B_53-th2-4cqDLQtGri2A42mLuKG71F-QPCNHGDJjD0@z>

---
 pkgs/by-name/bu/butterfly/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bu/butterfly/package.nix b/pkgs/by-name/bu/butterfly/package.nix
index 4ad3e4a05c1d..5e57df137fba 100644
--- a/pkgs/by-name/bu/butterfly/package.nix
+++ b/pkgs/by-name/bu/butterfly/package.nix
@@ -38,6 +38,8 @@ flutter344.buildFlutterApplication {
       runCommand "pubspec.lock.json"
         {
           inherit src;
+          strictDeps = true;
+          __structuredAttrs = true;
           nativeBuildInputs = [ yq-go ];
         }
         ''
