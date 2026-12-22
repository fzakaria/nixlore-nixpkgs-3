From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshwifty: enable structuredAttrs
Date: Tue, 22 Dec 2026 21:42:24 +0000
Message-ID: <606162.patch.cd893e80198a@nixpkgs.nixlore.dev>
In-Reply-To: <606162@nixpkgs.nixlore.dev>
References: <606162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606162/commits/cd893e80198ac69844ab51841d0086ea236e3f5d
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshwifty/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ss/sshwifty/package.nix b/pkgs/by-name/ss/sshwifty/package.nix
index 8f7f08649970..7fa95ba7efb7 100644
--- a/pkgs/by-name/ss/sshwifty/package.nix
+++ b/pkgs/by-name/ss/sshwifty/package.nix
@@ -66,6 +66,8 @@ buildGoLatestModule (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "WebSSH & WebTelnet client";
     homepage = "https://github.com/nirui/sshwifty";
