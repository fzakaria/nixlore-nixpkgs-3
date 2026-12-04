From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjfx*: enable strictDeps and structuredAttrs for all versions
Date: Fri, 04 Dec 2026 17:13:27 +0000
Message-ID: <597569.patch.294863a2cc8b@nixpkgs.nixlore.dev>
In-Reply-To: <597569@nixpkgs.nixlore.dev>
References: <597569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597569/commits/294863a2cc8b2acae70eb74066efeacbc2448ee0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjfx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index 8daf80a650e8..d954980e6104 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -70,8 +70,8 @@ stdenv.mkDerivation {
 
   inherit (source) src;
 
-  __structuredAttrs = atLeast27;
-  strictDeps = atLeast27;
+  __structuredAttrs = true;
+  strictDeps = true;
 
   patches =
     lib.optionals (!atLeast23) (
