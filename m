From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rss2email: fix build with `pyprojectVersionPatchHook`
Date: Wed, 30 Dec 2026 08:11:40 +0000
Message-ID: <609333.patch.35879acc8777@nixpkgs.nixlore.dev>
In-Reply-To: <609333@nixpkgs.nixlore.dev>
References: <609333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609333/commits/35879acc877795ea120a290b28200516f8ce3d6e
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rss2email/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/rs/rss2email/package.nix b/pkgs/by-name/rs/rss2email/package.nix
index 84868f8f4022..dd5f65a014d5 100644
--- a/pkgs/by-name/rs/rss2email/package.nix
+++ b/pkgs/by-name/rs/rss2email/package.nix
@@ -43,6 +43,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail '/usr/sbin/sendmail' 'sendmail'
   '';
 
+  nativeBuildInputs = with python3Packages; [
+    pyprojectVersionPatchHook
+  ];
+
   build-system = with python3Packages; [
     poetry-core
   ];
