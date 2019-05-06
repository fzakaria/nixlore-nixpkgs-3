From: "Lionello Lunesu" <lio+git@lunesu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adds pkgsCross.gnu32 and pkgsCross.gnu64 platforms
Date: Mon, 06 May 2019 08:53:10 +0000
Message-ID: <61038.patch.fb147b07add8@nixpkgs.nixlore.dev>
In-Reply-To: <61038@nixpkgs.nixlore.dev>
References: <61038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61038/commits/fb147b07add8186f4417b0cf64e276e444f4d6bb
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 94c7cfd7570f..d17af9fcc148 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -88,6 +88,9 @@ rec {
     config = "aarch64-unknown-linux-musl";
   };
 
+  gnu64 = { config = "x86_64-unknown-linux-gnu"; };
+  gnu32  = { config = "i686-unknown-linux-gnu"; };
+
   musl64 = { config = "x86_64-unknown-linux-musl"; };
   musl32  = { config = "i686-unknown-linux-musl"; };
 
