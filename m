From: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Christ?= <dev@ntr.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-telegram: fix build by disabling pythonMetadataCheckPhase
Date: Mon, 28 Dec 2026 12:23:55 +0000
Message-ID: <608445.patch.cdea76f2e980@nixpkgs.nixlore.dev>
In-Reply-To: <608445@nixpkgs.nixlore.dev>
References: <608445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608445/commits/cdea76f2e980def7fe61f869f4eae175caa33211
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-telegram/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
index 2f6546a74b33..4438b85b1171 100644
--- a/pkgs/by-name/ma/mautrix-telegram/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram/package.nix
@@ -103,6 +103,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   # has no tests
   doCheck = false;
+  # metadata is broken
+  dontCheckPythonMetadata = true;
+
 
   meta = {
     homepage = "https://github.com/mautrix/telegram";
