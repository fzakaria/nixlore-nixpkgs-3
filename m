From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] For example, run
Date: Tue, 11 Sep 2018 16:22:34 +0000
Message-ID: <46530.patch.921f309bb89c@nixpkgs.nixlore.dev>
In-Reply-To: <46530@nixpkgs.nixlore.dev>
References: <46530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46530/commits/921f309bb89c53a28374eb274c2b8f6341961ef9
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-instantiate --eval --strict -E 'with ((import ./lib).extend(self: super: { config = { configVersion = "16.03"; traceLevel = 0; }; })); showVal 1'
nix-instantiate --eval --strict -E 'with ((import ./lib).extend(self: super: { config = { configVersion = "16.03"; }; })); showVal 1
nix-instantiate --eval --strict -E 'with ((import ./lib).extend(self: super: { config = { configVersion = "17.03"; }; })); showVal 1
nix-instantiate --eval --strict -E 'with ((import ./lib).extend(self: super: { config = { configVersion = "18.03"; }; })); showVal 1
---
 lib/logging.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/logging.nix b/lib/logging.nix
index 5f8119b01ed6..1bfb0f6da43f 100644
--- a/lib/logging.nix
+++ b/lib/logging.nix
@@ -183,6 +183,7 @@ rec {
 
   showVal = with lib;
     deprecate {
+      silentBefore = "17.03";
       failingAfter = "18.03";
       what         = "showVal";
       replacement  = "traceSeqN";
