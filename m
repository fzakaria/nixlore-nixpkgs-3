From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bcat: propagate manpages
Date: Sat, 03 Feb 2018 06:50:35 +0000
Message-ID: <34548.patch.02af8a3fa5de@nixpkgs.nixlore.dev>
In-Reply-To: <34548@nixpkgs.nixlore.dev>
References: <34548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34548/commits/02af8a3fa5de27ed9e75633d5c1ee9d4138167de
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/bcat/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/bcat/default.nix b/pkgs/tools/text/bcat/default.nix
index 72fb8aa8e2ee..7f23e5166f47 100644
--- a/pkgs/tools/text/bcat/default.nix
+++ b/pkgs/tools/text/bcat/default.nix
@@ -4,6 +4,7 @@ bundlerApp {
   pname = "bcat";
   gemdir = ./.;
   exes = [ "bcat" "btee" "a2h" ];
+  manpages = [ "man/bcat.1" "man/btee.1" "man/a2h.1" ];
 
   meta = with lib; {
     description = "Pipe to browser utility";
