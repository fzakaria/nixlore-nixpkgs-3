From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/44] Move the set of aliases after 'self', such that we can later use the extend function.
Date: Thu, 17 Mar 2016 21:35:50 +0000
Message-ID: <14000.patch.f043ffcea463@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/f043ffcea463e3f965283e26b458b5fab5ddbbd9
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 188c548050ce..a0bae697db2f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16475,7 +16475,7 @@ let
 aliases = import ./aliases.nix self;
 
 in
-  aliases // helperFunctions // stdenvDefault // self // overrides;
+  helperFunctions // stdenvDefault // self // aliases // overrides;
 
 in
   pkgs
