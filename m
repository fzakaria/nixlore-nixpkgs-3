From: "Esteve Fernandez" <33620+esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Apply batched suggestions from code review
Date: Mon, 21 Dec 2026 22:08:48 +0000
Message-ID: <605737.patch.f65dde816860@nixpkgs.nixlore.dev>
In-Reply-To: <605737@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737/commits/f65dde816860bc87938528f6d87aed1d42114355
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Keenan Weaver <keenanweaver@protonmail.com>
---
 pkgs/by-name/ta/tangled-spindle/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tangled-spindle/package.nix b/pkgs/by-name/ta/tangled-spindle/package.nix
index fa124cf96ab0..723d10fe6d58 100644
--- a/pkgs/by-name/ta/tangled-spindle/package.nix
+++ b/pkgs/by-name/ta/tangled-spindle/package.nix
@@ -57,7 +57,10 @@ buildGoModule (finalAttrs: {
     inherit hydrant-ffi;
     tests.nixos = nixosTests.tangled-spindle;
     updateScript = nix-update-script {
-      extraArgs = [ "--version-regex=v(\\d+\\.\\d+\\.\\d+)$" ];
+      extraArgs = [
+         "--version-regex"
+         "v(\\d+\\.\\d+\\.\\d+)$"
+      ];
     };
   };
 
