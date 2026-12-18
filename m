From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winboat: enable structuredAttrs for guest-server
Date: Fri, 18 Dec 2026 14:34:10 +0000
Message-ID: <604232.patch.2ea010e5778b@nixpkgs.nixlore.dev>
In-Reply-To: <604232@nixpkgs.nixlore.dev>
References: <604232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604232/commits/2ea010e5778b4cd2146cbf0c6cdd136ee1709c2f
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/winboat/guest-server.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wi/winboat/guest-server.nix b/pkgs/by-name/wi/winboat/guest-server.nix
index fbe0f6b612c5..15952eb6e1b5 100644
--- a/pkgs/by-name/wi/winboat/guest-server.nix
+++ b/pkgs/by-name/wi/winboat/guest-server.nix
@@ -31,6 +31,8 @@ buildGoModule.override { inherit go; } {
     "-X main.CommitHash=${winboat.src.rev}"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     mainProgram = "winboat-server.exe";
     description = "Guest server for winboat";
