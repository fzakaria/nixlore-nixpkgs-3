From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] openssh: fix package used in passthru.tests
Date: Mon, 28 Dec 2026 23:21:35 +0000
Message-ID: <608718.patch.d584daf32891@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718/commits/d584daf328911bcb747d399397fe4715e10be29f
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228232135.am6FaXjCS9kHQXtZH3vzEyTRKtye1FiC6j6QpNjGDbM@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/op/openssh/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openssh/generic.nix b/pkgs/by-name/op/openssh/generic.nix
index 617fecc77614..8c21d8e3b1c4 100644
--- a/pkgs/by-name/op/openssh/generic.nix
+++ b/pkgs/by-name/op/openssh/generic.nix
@@ -287,7 +287,7 @@ stdenv.mkDerivation (finalAttrs: {
           test:
           test.extendNixOS {
             module = {
-              services.openssh.package = lib.mkForce finalAttrs.finalPackage;
+              programs.ssh.package = lib.mkForce finalAttrs.finalPackage;
             };
           };
       in
