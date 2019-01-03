From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: assert whether `name` or (`pname` and `version`) are given
Date: Thu, 03 Jan 2019 16:44:31 +0000
Message-ID: <53327.patch.627c2694658a@nixpkgs.nixlore.dev>
In-Reply-To: <53327@nixpkgs.nixlore.dev>
References: <53327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53327/commits/627c2694658a1c161cebd5c95fa6eecae5fb06c1
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the assertion, when a `pname` was missing, the whole trace was

    error: attribute 'pname' missing, at /home/freddy/Code/libraries/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:84:54

which is pretty useless if you happened to have changed a lot of
expressions.
---
 pkgs/stdenv/generic/make-derivation.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index f3c4afb613e6..bdd446c84711 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -80,6 +80,8 @@ rec {
 
     , ... } @ attrs:
 
+    assert (name != "") || (attrs?pname && attrs?version);
+
     let
       computedName = if name != "" then name else "${attrs.pname}-${attrs.version}";
 
