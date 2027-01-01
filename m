From: "Kamalei Zestri" <38802353+KamaleiZestri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] leave dynamicuser
Date: Fri, 01 Jan 2027 23:41:25 +0000
Message-ID: <610358.patch.03423793f3cc@nixpkgs.nixlore.dev>
In-Reply-To: <610358@nixpkgs.nixlore.dev>
References: <610358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610358/commits/03423793f3cc8d19897a35eb796b5da5f8aa96d1
X-GitHub-Login: KamaleiZestri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/shoko.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/shoko.nix b/nixos/modules/services/misc/shoko.nix
index 8e37c4131461..f32c2f248a74 100644
--- a/nixos/modules/services/misc/shoko.nix
+++ b/nixos/modules/services/misc/shoko.nix
@@ -85,6 +85,7 @@ in
       serviceConfig = {
         Type = "simple";
 
+        DynamicUser = true;
         User = cfg.user;
         StateDirectory = "shoko";
         StateDirectoryMode = 750;
