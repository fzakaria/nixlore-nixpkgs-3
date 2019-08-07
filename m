From: "Alex Guzman" <alex@guzman.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] roon-server: add back state directory
Date: Wed, 07 Aug 2019 19:05:13 +0000
Message-ID: <66291.patch.9fec6dfa39e3@nixpkgs.nixlore.dev>
In-Reply-To: <66291@nixpkgs.nixlore.dev>
References: <66291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66291/commits/9fec6dfa39e3a9a0deab6713d2626c7a95b3437f
X-GitHub-Login: reanimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/roon-server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/roon-server.nix b/nixos/modules/services/audio/roon-server.nix
index ba995ab93ec4..d4b0b098b78e 100644
--- a/nixos/modules/services/audio/roon-server.nix
+++ b/nixos/modules/services/audio/roon-server.nix
@@ -49,6 +49,7 @@ in {
         LimitNOFILE = 8192;
         User = cfg.user;
         Group = cfg.group;
+        StateDirectory = name;
       };
     };
     
