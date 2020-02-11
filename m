From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/52] haskell-primitive: avoid infinite recursion during evaluation
Date: Tue, 11 Feb 2020 11:36:29 +0000
Message-ID: <79819.patch.f95d327f4e00@nixpkgs.nixlore.dev>
In-Reply-To: <79819@nixpkgs.nixlore.dev>
References: <79819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79819/commits/f95d327f4e00792b8e6806b03ec6d294f181c2f4
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 813ab160a2cf..da63ec0c22a0 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -706,4 +706,8 @@ self: super: builtins.intersectAttrs super {
         wrapProgram $out/bin/mplayer-spot --prefix PATH : "${path}"
       '';
     });
+
+  # break infinite recursion with base-orphans
+  primitive = dontCheck super.primitive;
+
 }
