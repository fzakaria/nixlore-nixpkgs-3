From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] stdenv.mkDerivation: disallow LDFLAGS outside `env`
Date: Sun, 27 Oct 2019 10:49:42 +0000
Message-ID: <72074.patch.ddc0bf288a09@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/ddc0bf288a09ec9759fb4e45161a4250db7b3624
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 4e2d26d9e8fc..19787038f87f 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -103,6 +103,7 @@ in rec {
     assert lib.isList (attrs.installTargets or []);
     assert !(attrs ? CFLAGS);
     assert !(attrs ? CXXFLAGS);
+    assert !(attrs ? LDFLAGS);
     assert !(attrs ? NIX_LDFLAGS);
     assert !(attrs ? NIX_CFLAGS_COMPILE);
     assert !(attrs ? NIX_CFLAGS_LINK);
