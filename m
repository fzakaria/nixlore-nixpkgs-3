From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] stdenv: assert CXXFLAGS -> env
Date: Sun, 27 Oct 2019 10:49:07 +0000
Message-ID: <72074.patch.fc0604eeec56@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/fc0604eeec56a475a9fd6afda9f4f0ab7459b43a
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 175d93e3304d..305ab900afb3 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -101,6 +101,7 @@ in rec {
     assert lib.isList (attrs.patchFlags or []);
     assert lib.isList (attrs.installFlags or []);
     assert lib.isList (attrs.installTargets or []);
+    assert !(attrs ? CXXFLAGS);
     assert !(attrs ? NIX_LDFLAGS);
     assert !(attrs ? NIX_CFLAGS_COMPILE);
     assert !(attrs ? NIX_CFLAGS_LINK);
