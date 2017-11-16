From: "Periklis Tsirakidis" <periklis.tsirakidis@holidaycheck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! docker-cli: enable darwin support
Date: Thu, 16 Nov 2017 11:53:26 +0000
Message-ID: <31737.patch.1434c5ed9c5f@nixpkgs.nixlore.dev>
In-Reply-To: <31737@nixpkgs.nixlore.dev>
References: <31737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31737/commits/1434c5ed9c5f9f9f1253f258f759d6dc2ebc0eea
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index ae3106669b52..2aa418f0d844 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -195,7 +195,7 @@ rec {
       description = "An open source project to pack, ship and run any application as a lightweight container";
       license = licenses.asl20;
       maintainers = with maintainers; [ nequissimus offline tailhook vdemeester periklis ];
-      platforms = with platforms; [ linux darwin ];
+      platforms = with platforms; linux ++ darwin;
     };
   });
 
