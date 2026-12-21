From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] obelisk: do not redundantly set strictDeps
Date: Mon, 21 Dec 2026 14:41:48 +0000
Message-ID: <605566.patch.58ba5e532750@nixpkgs.nixlore.dev>
In-Reply-To: <605566@nixpkgs.nixlore.dev>
References: <605566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605566/commits/58ba5e532750dbc80f1a9dc5a1b18290d5acc3a4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221144148.wu_A7_9ZgC9rxmaO3ldzhhkw2qJM-y26iBcG-8IOTEM@z>

---
 pkgs/by-name/ob/obelisk/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ob/obelisk/package.nix b/pkgs/by-name/ob/obelisk/package.nix
index 91a941fd78ca..60f9587228e9 100644
--- a/pkgs/by-name/ob/obelisk/package.nix
+++ b/pkgs/by-name/ob/obelisk/package.nix
@@ -15,8 +15,6 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     hash = "sha256-n5FK6ZBItrYFYAIY5hAPT0aV7CqfBZb06YluhbrFF0E=";
   };
 
-  strictDeps = true;
-
   nativeBuildInputs = with ocamlPackages; [ menhir ];
   buildInputs = with ocamlPackages; [ re ];
 
