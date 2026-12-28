From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] openssh: fix package used in passthru.tests
Date: Mon, 28 Dec 2026 23:21:38 +0000
Message-ID: <608718.patch.b43ba08bbe16@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718/commits/b43ba08bbe1678fb437ebddfb979027daa68ce62
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/op/openssh/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openssh/generic.nix b/pkgs/by-name/op/openssh/generic.nix
index bd9c9932022d..0a5663c5ba33 100644
--- a/pkgs/by-name/op/openssh/generic.nix
+++ b/pkgs/by-name/op/openssh/generic.nix
@@ -293,7 +293,7 @@ stdenv.mkDerivation (finalAttrs: {
           test:
           test.extendNixOS {
             module = {
-              services.openssh.package = lib.mkForce finalAttrs.finalPackage;
+              programs.ssh.package = lib.mkForce finalAttrs.finalPackage;
             };
           };
       in
