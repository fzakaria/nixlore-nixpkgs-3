From: "Las" <las@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/transmission: Require encryption by default
Date: Sat, 16 May 2020 02:32:38 +0000
Message-ID: <87920.patch.72becf621bcd@nixpkgs.nixlore.dev>
In-Reply-To: <87920@nixpkgs.nixlore.dev>
References: <87920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87920/commits/72becf621bcd03a16f57b30c4c8cfe0a11b6d63d
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like the sane default, since you typically always want your traffic to be encrypted.
This *is* kind of a breaking change, but I assume that people who have not explicitly set their settings most likely just don't know that encryption isn't enforced by default.
---
 nixos/modules/services/torrent/transmission.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index fd28b94f7be3..e9d6e7875740 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -53,6 +53,7 @@ in
             download-dir = downloadDir;
             incomplete-dir = incompleteDir;
             incomplete-dir-enabled = true;
+            encryption = 2;
           };
         example =
           {
