From: "Joonhoe Kim" <26rote@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailpit: only build mailpit and sendmail
Date: Mon, 14 Dec 2026 17:44:17 +0000
Message-ID: <602409.patch.1d8ec9d10d08@nixpkgs.nixlore.dev>
In-Reply-To: <602409@nixpkgs.nixlore.dev>
References: <602409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602409/commits/1d8ec9d10d08a06b3a8784ae5cbc1c001bd2cb55
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit e88b2c0be804dd92cb316749ddfba332606a116f)
---
 pkgs/by-name/ma/mailpit/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/mailpit/package.nix b/pkgs/by-name/ma/mailpit/package.nix
index 4af3b4aa66d8..65805304738a 100644
--- a/pkgs/by-name/ma/mailpit/package.nix
+++ b/pkgs/by-name/ma/mailpit/package.nix
@@ -70,6 +70,11 @@ buildGoModule (finalAttrs: {
   pname = "mailpit";
   inherit src version vendorHash;
 
+  subPackages = [
+    "."
+    "sendmail"
+  ];
+
   env.CGO_ENABLED = 0;
 
   ldflags = [
