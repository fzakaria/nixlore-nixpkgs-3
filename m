From: "Joonhoe Kim" <26rote@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lefthook: only build the main package
Date: Mon, 14 Dec 2026 06:09:44 +0000
Message-ID: <602202.patch.b8a8ffd21e16@nixpkgs.nixlore.dev>
In-Reply-To: <602202@nixpkgs.nixlore.dev>
References: <602202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602202/commits/b8a8ffd21e166d4df6f6e1cd147e062f76b2b91b
X-GitHub-Login: joonhoekim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/le/lefthook/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/le/lefthook/package.nix b/pkgs/by-name/le/lefthook/package.nix
index 0b166a8acd88..a738f0beb7b0 100644
--- a/pkgs/by-name/le/lefthook/package.nix
+++ b/pkgs/by-name/le/lefthook/package.nix
@@ -19,6 +19,8 @@ buildGo127Module (finalAttrs: {
 
   vendorHash = "sha256-lDcj2IxAN26+KFLyCinfqvdIr96X9OBU7UsRdf6mQ7w=";
 
+  subPackages = [ "." ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   ldflags = [
