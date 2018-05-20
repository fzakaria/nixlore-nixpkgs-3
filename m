From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] check-meta.nix: specify meta.timeout (used by Hydra)
Date: Sun, 20 May 2018 22:55:53 +0000
Message-ID: <40844.patch.b50443b5c4ac@nixpkgs.nixlore.dev>
In-Reply-To: <40844@nixpkgs.nixlore.dev>
References: <40844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40844/commits/b50443b5c4ac0f382c49352a892b9d5d970eb4e7
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 113b95f3ab00..077c465baef1 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -165,6 +165,8 @@ let
     isFcitxEngine = bool;
     isIbusEngine = bool;
     isGutenprint = bool;
+    # Hydra build timeout
+    timeout = int;
   };
 
   checkMetaAttr = k: v:
