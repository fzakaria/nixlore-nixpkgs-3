From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi-bin: 0.16.11 -> 0.17.4
Date: Mon, 08 Apr 2019 16:25:41 +0000
Message-ID: <58761.r223952422@nixpkgs.nixlore.dev>
In-Reply-To: <58761@nixpkgs.nixlore.dev>
References: <58761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58761#pullrequestreview-223952422
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Darwin sha256 must be updated, something like:
```
From 0fe1f088963605360a48e406fc5f0c2afad3ea9f Mon Sep 17 00:00:00 2001
From: nix-review <nix-review@example.com>
Date: Mon, 8 Apr 2019 12:22:39 -0400
Subject: [PATCH] Update darwin sha256

---
 pkgs/tools/admin/pulumi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
index 9485be41cb0..2d4b6527323 100644
--- a/pkgs/tools/admin/pulumi/default.nix
+++ b/pkgs/tools/admin/pulumi/default.nix
@@ -14,7 +14,7 @@ let
     };
     "x86_64-darwin" = {
       url = "https://get.pulumi.com/releases/sdk/pulumi-v${version}-darwin-x64.tar.gz";
-      sha256 = "1mkz9bkkvpvbpzfnvwpx4892zd05bvjz5rbfwhwzm3wzfcjjs16i";
+      sha256 = "1cn4mbgzq86d69mpp341zxfl8baakz0n5p9yd5chxrjjvxb6i629";
     };
   };

--
2.19.2
```
