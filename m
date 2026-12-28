From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] spidermonkey_140: enable structuredAttrs
Date: Mon, 28 Dec 2026 15:59:31 +0000
Message-ID: <608549.patch.0635a1557334@nixpkgs.nixlore.dev>
In-Reply-To: <608549@nixpkgs.nixlore.dev>
References: <608549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608549/commits/0635a1557334d0dbdb472118ade8b375c094d631
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index 3621597ef75b..41433649ea9d 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -179,6 +179,8 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = lib.getExe (callPackage ./update.nix { version = lib.versions.major version; });
   };
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://www.firefox.com/en-US/firefox/${version}/releasenotes/";
     description = "Mozilla's JavaScript engine written in C/C++";
